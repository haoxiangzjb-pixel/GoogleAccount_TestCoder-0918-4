program leer_guardar_aleatorio
    implicit none
    integer :: i, n, ios
    integer, parameter :: max_datos = 1000
    real :: datos(max_datos)
    character(len=100) :: linea
    character(len=50) :: archivo_entrada
    character(len=100) :: archivo_salida
    character(len=8) :: rand_suffix
    integer :: unidad_in, unidad_out
    real :: seed_val
    
    ! Nombre del archivo de entrada (se puede cambiar)
    archivo_entrada = 'datos_entrada.txt'
    
    ! Abrir archivo de entrada
    unidad_in = 10
    open(unit=unidad_in, file=archivo_entrada, status='old', action='read', iostat=ios)
    if (ios /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada:', archivo_entrada
        stop 1
    end if
    
    ! Leer datos del archivo
    n = 0
    do
        read(unidad_in, *, iostat=ios) datos(n+1)
        if (ios /= 0) exit
        n = n + 1
        if (n >= max_datos) exit
    end do
    close(unidad_in)
    
    print *, 'Se leyeron', n, 'datos del archivo de entrada'
    
    ! Generar número aleatorio para el nombre del archivo
    call random_seed()
    call random_number(seed_val)
    
    ! Convertir el número aleatorio a una cadena para el sufijo
    write(rand_suffix, '(F8.6)') seed_val
    ! Eliminar el punto decimal y espacios
    rand_suffix = adjustl(rand_suffix)
    
    ! Crear nombre de archivo de salida con sufijo aleatorio
    write(archivo_salida, '(A,A,A)') 'datos_salida_', trim(rand_suffix(3:8)), '.txt'
    
    print *, 'Guardando datos en:', trim(archivo_salida)
    
    ! Abrir archivo de salida
    unidad_out = 20
    open(unit=unidad_out, file=archivo_salida, status='replace', action='write', iostat=ios)
    if (ios /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida:', archivo_salida
        stop 2
    end if
    
    ! Escribir datos en el archivo de salida
    write(unidad_out, '(A,I0)') '# Número de datos:', n
    do i = 1, n
        write(unidad_out, '(F20.6)') datos(i)
    end do
    
    close(unidad_out)
    
    print *, 'Datos guardados exitosamente en:', trim(archivo_salida)
    
end program leer_guardar_aleatorio
