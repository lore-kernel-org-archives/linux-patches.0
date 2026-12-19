Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695507;
	b=fy6j/hUh4SFQmciUyzUWDXlnyE6SMGmG6p/s77Apq/8HGMFK5kl3+Ps9lFIF79vqgNHs
	 8iudj/+BL9hXX3irlNg8vYae/RwQYbiMlBASh+R+574NM1uwTHMbYEPETVqUytxXmkBNo
	 dvlofDxmM9ZWTObYNwPp7tGuQkE3As7keMLJ2q3eOygRvOhNN95kffQrUwGXLMSx6qNay
	 ZkwnEMJB8oIpW0fhK6+oifZe+n/Lu6yiLaRc8tvB2QwRWpxfQWcOTKyYsrc1X4HXZ85gj
	 3UTCY8aiQFFeiHmYJGzgCkJuBXLg5miLla59Hc6/Gd5gthDuGXvL6hGlvIT/FswRV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695507;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W43iaaPsAkO6M9qZmGT/CWdsj+UhFWuAWFKgikSmpmk=;
	b=XloPVgVGjR7SYQVBXFYZmTNtNSCxD71ws86V9kKsw3TO28FTLgVwOQ/686yJC6sBrxH7
	 rxlG1S+iQmT6G59AVIEl5OBB0+GniZ3oaNBFs6NkxA3eW/5jnVa4npNhxx/StEOuzZq/E
	 ntFAZNebgksLwo8oVs/y1dgMGP1PkWDSdDdbN887DNNDanNFLjVt/CcIsTAvEc9AKFSOd
	 aRt0g8fFXCdNFROtwaxECpZY+9YJU9P3JWfzDFrc4/feK7jMnBq7tXiS8B4yg4NMGFF1y
	 DAWzFmn7B2eeHkqY5GPhWWnN6JdxNKEyI6jvadX+CO9v2erML12lmWSqIb+TPDatbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzEwoB11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13FC606A32F;
	Sat, 19 Dec 2026 15:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzEwoB11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E851F000D9;
	Sat, 19 Dec 2026 15:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695507;
	bh=W43iaaPsAkO6M9qZmGT/CWdsj+UhFWuAWFKgikSmpmk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZzEwoB11fqrJNqTNH15ya/ek9FJ21AuL0tIWY8GyXWGOYu3CbB4pyZqxE3LvASNqF
	 Gl6hfAW5B2jw+TSWw7ooB5jDNafz6FKNANSsuMSeASpOBRqujvYwlU5ymKBpv2H5D6
	 +k324unxdHRb8zwA3VRZsY3mhHsZP2JVODmjf57Gb5QYMF/n96sm36bOS+p5MeKcwO
	 f429ap6DUzlnPDntX7OuCO+M2MOlRqtBSJPItu6Cs0g+58bnuEo2AEBtUv1dPXfS/d
	 caOEspe2TSttPlgL0AfCxl88mDjkO0Z+Kw/MSXILbbCtcCYUuzEtSo9IfEyODFlPmu
	 LJ93S7HH+g3AA==
Date: Sat, 19 Dec 2026 16:51:42 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org, Randy Dunlap <rdunlap@infradead.org>,
 patches@lists.linux.dev, rust-for-linux@vger.kernel.org,
 skhan@linuxfoundation.org
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering
 javascript
Message-ID: <20261219165142.0b80fcd6@foz.lan>
In-Reply-To: <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
	<20261218231904.92344-1-ojeda@kernel.org>
	<20261219143723.1b5d49f6@foz.lan>
	<CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 19 Dec 2026 15:10:11 +0100
Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:

> On Sat, Dec 19, 2026 at 2:37=E2=80=AFPM Mauro Carvalho Chehab
> <mchehab+huawei@kernel.org> wrote:
> >
> > Why are you replying today to a patch wrote back in May? You should pro=
bably
> > just send this as a separate patch mentioning the previous commit. =20
>=20
> Because I didn't know if the change here was intentional or not, so I
> replied here and if it was an intentional change, then the patch
> wouldn't matter (which is also why I marked it as RFC).

The conversion into a table was intentional: it is easier seeing it
as a table than as a list. It also makes easier to use the javascript
to filter it.

What it was not intentional were to break cross-references.

>=20
> > Please ask it to generate a spartan concise description... Otherwise
> > I'll need to ask my LLM to read it ;-) =20
>=20
> We can definitely move the alternatives out below the `---` line, but
> to clarify: I wanted to keep them in the email at least because it is
> a bit subtle why the others do not work (it actually picked one of the
> others first which didn't work well in certain cases; e.g. the other
> renderers).

I got too bored while trying to read the LLM crappy description ;-)

The description is a lot bigger than the actual fix, and it was very
confusing to read. Just 3 or 4 lines of text would probably be enough
to describe what the patch is intended to do.

>=20
> > Otherwise, adding a reference for each maintainer's entry makes sense to
> > me. It used to be like that, so if this is now broken, it is likely a
> > regression, so a fixes tag may make sense. =20
>=20
> Since it seems it wasn't intentional, then indeed:
>=20
> Fixes: 11bb115dd5b0 ("docs: maintainers_include: add a filtering javascri=
pt")
>=20
> I guess Cc: stable doesn't matter much since probably there aren't
> links out there to the anchors of stable docs, but up to you of
> course.

Agreed: this doesn't require backports, but it is still goot to have
the fixes there to point what broke it.


Regards,
Mauro
