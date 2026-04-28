// Prueba_ASM_x64.cpp : Este archivo contiene la función "main". La ejecución del programa comienza y termina ahí.
//

#include <iostream>

using namespace std;


extern "C" void SumaVectores(float *pV1, float *pV2, float *pR,  int N);


float V1[1000] = { 5.0, 5.0, 5.0, 5.0, 5.0, 5.0,5.0, 5.0 };
float V2[1000] = { 10.0, 10.0, 10.0, 10.0,10.0, 10.0, 10.0, 10.0, 10.0,10.0 };
float R[1000] = { 0.0 };


int main()
{

	//time1 = gettimeStamp(); Usando RDTSC instruction
    cout << "Hello World!\n" <<endl;

	//TODO: Falta Inicializar los vectores v1 con 5.0 y v2 con 10.0 para 
	// los 1000 datos float32
	// Definir una función que reciba como entrada la dirección de un vector, 
	// el número de elementos y el valor a asignar a cada componente
	// Ejemplo: InitVector(V1, 1000, 5.0);

	// dirV1 --> RCX
	// dirV2 -->RDX
	// dirR --> R8
	// N --> R9
	SumaVectores(V1, V2, R, 1000);


}
