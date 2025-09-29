import csv
import pymysql

class Curso:
    def __init__(self, codigo, nombre, nombre_abreviado, entidad_subtipo, estado,
                 disponible_para, responsable_academica, creditos, horas_semanales,
                 horas_totales, requiere_cursada, requiere_examen, permite_promocion,
                 permite_rendir_libre, aprobacion_x_resolucion, vigencia, promediable,
                 sale_listado, cantidad_de_aplazos, escala_nota_cursada_regular,
                 escala_nota_cursada_promocion, escala_nota_examen, escala_nota_equivalencia,
                 contenido):
        self.codigo = codigo
        self.nombre = nombre
        self.nombre_abreviado = nombre_abreviado
        self.entidad_subtipo = entidad_subtipo
        self.estado = estado
        self.disponible_para = disponible_para
        self.responsable_academica = responsable_academica
        self.creditos = creditos
        self.horas_semanales = horas_semanales
        self.horas_totales = horas_totales
        self.requiere_cursada = requiere_cursada
        self.requiere_examen = requiere_examen
        self.permite_promocion = permite_promocion
        self.permite_rendir_libre = permite_rendir_libre
        self.aprobacion_x_resolucion = aprobacion_x_resolucion
        self.vigencia = vigencia
        self.promediable = promediable
        self.sale_listado = sale_listado
        self.cantidad_de_aplazos = cantidad_de_aplazos
        self.escala_nota_cursada_regular = escala_nota_cursada_regular
        self.escala_nota_cursada_promocion = escala_nota_cursada_promocion
        self.escala_nota_examen = escala_nota_examen
        self.escala_nota_equivalencia = escala_nota_equivalencia
        self.contenido = contenido

conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='root',
    password='qmzp1029',
    database='fiadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

try:
    with conexion.cursor() as cursor:
        sql_query = """
            SELECT idcarrera, matxcurso.idplan, curso, matxcurso.idplan,
            CONCAT('5.Matrículas', idcarrera, YEAR(plan.fecha), '-', curso) AS codigo, rtrim(ltrim( materia.nombre)) as nombre_materia
            FROM fiadm.matxcurso
            INNER JOIN fiadm.plan ON matxcurso.idplan = plan.idplan 
            inner join fiadm.materia on 
            matxcurso.idfacultad = materia.idfacultad
            and matxcurso.idplan = materia.idplan
            and matxcurso.idmateria = materia.Mat_id_real
        """
        cursor.execute(sql_query)

        resultados = cursor.fetchall()

        nombre_archivo = "actividades.csv"

        prev_idcarrera = None
        prev_idplan = None
        prev_curso = None
        contador = 0

        with open(nombre_archivo, mode='w', newline='', encoding='utf-8') as archivo_csv:
            escritor_csv = csv.writer(archivo_csv, delimiter='|')

            escritor_csv.writerow([
                  "codigo", "nombre_materia",
                "nombre_abreviado", "entidad_subtipo", "estado", "disponible_para",
                "responsable_academica", "creditos", "horas_semanales", "horas_totales",
                "requiere_cursada", "requiere_examen", "permite_promocion",
                "permite_rendir_libre", "aprobacion_x_resolucion", "vigencia",
                "promediable", "sale_listado", "cantidad_de_aplazos",
                "escala_nota_cursada_regular", "escala_nota_cursada_promocion",
                "escala_nota_examen", "escala_nota_equivalencia", "contenido"
            ])

            for resultado in resultados:
                if resultado["idcarrera"] != prev_idcarrera or resultado["idplan"] != prev_idplan or resultado["curso"] != prev_curso:
                    contador = 1
                else:
                    contador += 1

                codigo = f'{resultado["codigo"]}{str(contador).zfill(2)}'


               
                curso = Curso(
                    codigo=codigo,
                    nombre=resultado["nombre_materia"],
                    nombre_abreviado="",  
                    entidad_subtipo="",  
                    estado="",  
                    disponible_para="",  
                    responsable_academica="",  
                    creditos="",  
                    horas_semanales="",  
                    horas_totales="",  
                    requiere_cursada="",  
                    requiere_examen="",  
                    permite_promocion="",  
                    permite_rendir_libre="",  
                    aprobacion_x_resolucion="",  
                    vigencia="",  
                    promediable="",  
                    sale_listado="",  
                    cantidad_de_aplazos="",  
                    escala_nota_cursada_regular="",  
                    escala_nota_cursada_promocion="",  
                    escala_nota_examen="",  
                    escala_nota_equivalencia="",  
                    contenido=""  
                )
                escritor_csv.writerow([
                     
                    curso.codigo, curso.nombre, curso.nombre_abreviado, curso.entidad_subtipo,
                    curso.estado, curso.disponible_para, curso.responsable_academica, curso.creditos,
                    curso.horas_semanales, curso.horas_totales, curso.requiere_cursada,
                    curso.requiere_examen, curso.permite_promocion, curso.permite_rendir_libre,
                    curso.aprobacion_x_resolucion, curso.vigencia, curso.promediable,
                    curso.sale_listado, curso.cantidad_de_aplazos,
                    curso.escala_nota_cursada_regular, curso.escala_nota_cursada_promocion,
                    curso.escala_nota_examen, curso.escala_nota_equivalencia, curso.contenido
                ])


                prev_idcarrera = resultado["idcarrera"]
                prev_idplan = resultado["idplan"]
                prev_curso = resultado["curso"]

        print(f"Se han guardado los resultados en el archivo '{nombre_archivo}'.")

finally:
    conexion.close()