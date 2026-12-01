using System;
using System.ComponentModel;
using System.Drawing;
using System.Windows.Forms;

namespace CrackMes;

public class _3288b : Form
{
	private IContainer _4ecb85a078 = null;

	private Button d1bf917;

	private TextBox _2f6b17ab;

	private Label _62a0af;

	private Label _184221;

	public _3288b()
	{
		f95ce4cfe245e3c4bc7();
	}

	private void _11d3f675ff96b(object _295180, EventArgs e)
	{
		//IL_002f: Unknown result type (might be due to invalid IL or missing references)
		//IL_0020: Unknown result type (might be due to invalid IL or missing references)
		if (((Control)_2f6b17ab).Text == "crackedatfortnite")
		{
			MessageBox.Show("Correct, you are very smart!!!");
		}
		else
		{
			MessageBox.Show("Wrong!");
		}
	}

	protected override void Dispose(bool e34178a5e)
	{
		if (e34178a5e && _4ecb85a078 != null)
		{
			_4ecb85a078.Dispose();
		}
		((Form)this).Dispose(e34178a5e);
	}

	private void f95ce4cfe245e3c4bc7()
	{
		//IL_0002: Unknown result type (might be due to invalid IL or missing references)
		//IL_000c: Expected O, but got Unknown
		//IL_000d: Unknown result type (might be due to invalid IL or missing references)
		//IL_0017: Expected O, but got Unknown
		//IL_0018: Unknown result type (might be due to invalid IL or missing references)
		//IL_0022: Expected O, but got Unknown
		//IL_0023: Unknown result type (might be due to invalid IL or missing references)
		//IL_002d: Expected O, but got Unknown
		//IL_00ce: Unknown result type (might be due to invalid IL or missing references)
		//IL_00d8: Expected O, but got Unknown
		//IL_0144: Unknown result type (might be due to invalid IL or missing references)
		//IL_014e: Expected O, but got Unknown
		//IL_01cb: Unknown result type (might be due to invalid IL or missing references)
		//IL_01d5: Expected O, but got Unknown
		d1bf917 = new Button();
		_2f6b17ab = new TextBox();
		_62a0af = new Label();
		_184221 = new Label();
		((Control)this).SuspendLayout();
		((Control)d1bf917).Location = new Point(160, 159);
		((Control)d1bf917).Name = "button1";
		((Control)d1bf917).Size = new Size(132, 40);
		((Control)d1bf917).TabIndex = 0;
		((Control)d1bf917).Text = "Login";
		((ButtonBase)d1bf917).UseVisualStyleBackColor = true;
		((Control)d1bf917).Click += _11d3f675ff96b;
		((Control)_2f6b17ab).Font = new Font("Microsoft Sans Serif", 15.75f, (FontStyle)0, (GraphicsUnit)3, (byte)0);
		((Control)_2f6b17ab).Location = new Point(103, 122);
		((Control)_2f6b17ab).Name = "textBox1";
		((Control)_2f6b17ab).Size = new Size(246, 31);
		((Control)_2f6b17ab).TabIndex = 1;
		((Control)_62a0af).AutoSize = true;
		((Control)_62a0af).Font = new Font("Microsoft Sans Serif", 27.75f, (FontStyle)1, (GraphicsUnit)3, (byte)0);
		((Control)_62a0af).Location = new Point(50, 23);
		((Control)_62a0af).Name = "label1";
		((Control)_62a0af).Size = new Size(359, 42);
		((Control)_62a0af).TabIndex = 2;
		((Control)_62a0af).Text = "Very hard crack me";
		((Control)_184221).AutoSize = true;
		((Control)_184221).Font = new Font("Microsoft Sans Serif", 14.25f, (FontStyle)0, (GraphicsUnit)3, (byte)0);
		((Control)_184221).Location = new Point(1, 126);
		((Control)_184221).Name = "label2";
		((Control)_184221).Size = new Size(102, 24);
		((Control)_184221).TabIndex = 3;
		((Control)_184221).Text = "Password: ";
		((ContainerControl)this).AutoScaleDimensions = new SizeF(6f, 13f);
		((ContainerControl)this).AutoScaleMode = (AutoScaleMode)1;
		((Form)this).ClientSize = new Size(453, 284);
		((Control)this).Controls.Add((Control)(object)_184221);
		((Control)this).Controls.Add((Control)(object)_62a0af);
		((Control)this).Controls.Add((Control)(object)_2f6b17ab);
		((Control)this).Controls.Add((Control)(object)d1bf917);
		((Control)this).Name = "Form1";
		((Control)this).Text = "Hard crack me";
		((Control)this).ResumeLayout(false);
		((Control)this).PerformLayout();
	}
}
