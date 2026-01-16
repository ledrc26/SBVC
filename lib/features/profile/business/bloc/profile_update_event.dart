abstract class ProfileUpdateEvent 
{
}

class PickImage extends ProfileUpdateEvent
{
}

class TakePhoto extends ProfileUpdateEvent
{
}

class FormSubmit extends ProfileUpdateEvent
{
  int id;
  FormSubmit({required this.id});
}

class ResetImage extends ProfileUpdateEvent
{
}