Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703928;
	b=YbuSm+A2xFx9p6aWEdVOClT4veuWOeX/BBYTiu3b61B0zKL2rIAwFEp5IOrNwREfz99l
	 4T+JUJsFhm91ZnOEeLARwpdJQtSHENcK7a9u8ntBZDKIpacgFmDBIEZwd0xz9X6VxORiX
	 D0L2++QnK+bvnFd5Ei4yfaOmjd6AVMVq4JA4KT/Az11Q0qAZwetKtUdf0zEmvjLbgpQDN
	 Zzt9kGir5pV5Affi7/PtijI/O5d10TfcpSaE9/jGc1jOHDeE91IrnmpavJKIPBEk8h+Bv
	 q2CzHhu1hjkv9V1/7NmiU/QOXkuyx2GIUdrFadIHu084FjkwQLYfNOzlaTgAsmYMw+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703928;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BumbUumeEniDlNnex+qoyJIcub3EIAjKvo9l3dBctjY=;
	b=y21iShMtwCIqgIC79nIdcv+8nb7B4MqfNACxEY+1W5vY/R5FtFhw+2n5y1HdY80JacBO
	 MLzoHE0SOyawJv3K5W4Yk/MxR7HF+WaQhR0SjAZ7vWHaaZgIihRLaikTkLtLYaHI0l1RW
	 rSmGWpp8nj9gz5nH58ObbwIJcZeje2GsXX2PR5OrYdP5CXsboiNli5Jx2p7yb9oUqWRiM
	 qBDgVn1fCBINHue2eNJD0PLtiYQhtUbsdocIMsJmXDi8hAQls3Kg8z6Cq10YdPoyWGndf
	 euogl9xFwg8KC45gSJ4ggRlgw6Jx02TMP49KU0czJRBNTPPg5TH441pu0TzyakRWdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2d5oM5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9019606A32F;
	Sat, 19 Dec 2026 18:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2d5oM5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6961F000D9;
	Sat, 19 Dec 2026 18:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703928;
	bh=BumbUumeEniDlNnex+qoyJIcub3EIAjKvo9l3dBctjY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=o2d5oM5Z1JYA0fyhEGIXcD8P2LnsgUH1UzA472sSr5/Bw6ufcCEP7Z13RRG9aYO0z
	 928m2+GCsMLuoZT951qWhJFOoHSos8C33EcsAAcuNJBQEU9oU394kP61tnufBMTmEt
	 4aT1MJicULFE/QhlA+z1QcOwCpBG7m9wguqQ0ZJcwEy+OFtrU7i23LgGW9MNNkctVw
	 R411mCKZJVy2/JzyO6IcGlyQzrhmEhTTqlugzJnKARhCfPVszwe/vrWhUBzO9srs9x
	 H0c7kqsN1sQixpPUJv4VKt1NXiVGomtk0Z6Vb1dJhd4bdCEo/HyRZmUpMMyN4h8Wrf
	 a3Nijog3Bwf8Q==
Date: Sat, 19 Dec 2026 19:12:02 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org, Randy Dunlap <rdunlap@infradead.org>,
 patches@lists.linux.dev, rust-for-linux@vger.kernel.org,
 skhan@linuxfoundation.org
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering
 javascript
Message-ID: <20261219191202.3b3c97c3@foz.lan>
In-Reply-To: <CANiq72=6HYu5qi3sp_qLwx90S_n7KoZpZper2u-WxR5D39BAhw@mail.gmail.com>
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
	<20261218231904.92344-1-ojeda@kernel.org>
	<20261219143723.1b5d49f6@foz.lan>
	<CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
	<20261219165142.0b80fcd6@foz.lan>
	<CANiq72=6HYu5qi3sp_qLwx90S_n7KoZpZper2u-WxR5D39BAhw@mail.gmail.com>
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

On Sat, 19 Dec 2026 17:17:00 +0100
Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:

> On Sat, Dec 19, 2026 at 4:51=E2=80=AFPM Mauro Carvalho Chehab
> <mchehab+huawei@kernel.org> wrote:
> >
> > The conversion into a table was intentional: it is easier seeing it
> > as a table than as a list. It also makes easier to use the javascript
> > to filter it. =20
>=20
> I was referring to the anchors going away, not the table, i.e. it
> isn't clear from your patch if that was intentional or not, or whether
> it was considered or not, and thus I replied here asking about the
> anchors.
>=20
> > The description is a lot bigger than the actual fix, and it was very
> > confusing to read. Just 3 or 4 lines of text would probably be enough
> > to describe what the patch is intended to do. =20
>=20
> 4 lines are not enough for such a patch: 4 lines is already the first
> paragraph + link that just answers the "why" of the patch. Then one
> has to describe the solution at least a bit and so on, so it cannot be
> that short, but I will shorten it.

Sure, use more lines if needed. By ~3-4 lines, I meant that something=20
like this is probably enough:

	docs: maintainers_include: fix maintainers cross references

	After changeset xxx ("yyy"), maintainers entries stopped creating
	proper Sphinx cross references. Fix it by doing <something>.

	Fixes: xxx ("yyy")
	Signed-off-by: ...

---

Out of curiosity, gpt-6.2 sol made this suggestion with 4 lines at the
description (I just asked it to be objective and spartan):

  docs: maintainers_include: fix maintainers cross references

  After commit 11bb115dd5b0 ("docs: maintainers_include: add a filtering ja=
vascript"),
  MAINTAINERS entries lost their hyperlink targets.

  Restore the anchors by using a Sphinx role to make subsystem names
  implicit hyperlink targets, preserving their original IDs.

  Fixes: 11bb115dd5b0 ("docs: maintainers_include: add a filtering javascri=
pt")
  Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

>=20
> (By the way, a diff being short or large doesn't imply the commit
> message should be short or large...)

True. Several one-line patches require very long explanations ;-)

Not the case here.

Thanks,
Mauro
