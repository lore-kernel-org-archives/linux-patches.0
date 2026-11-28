Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904782;
	b=M6VLtVjg8udSWyOJ6LC9hO7cuofoSEq05M4HczFBkmMIBhVhK3XdoPJ1E2MQu886Ky/H
	 HtXacUw2EjfvM0SWcIhBTslZ/RmG/jVVoyixox9+tBnd6RBInIP6RU6cz7TOV4QY74mDH
	 X5zookRg8FZprofClrgZZbDYfVg6NfaTSZfD6FUuDR9G8eeZ5MuRcS1D1fOT4hM0BqeWx
	 DIn6RBKZnc6CqA0XbIFbr5sg0vFCc3+7MMyAkwB1nQ980o3UZTjUj8FZpNAnp09wnrPy6
	 0mfwfvYIeKr1MJMhH5FT12XVwWMlIc6gl7ZWLDiCPmH2LrEg60sg4QveaTs/T0eIqcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
	b=xJMr1kjHpQ2xrO9Wrd5nBpo6eg020GR7h9BsWqkTgZQGJfvIlrpIEV1Iaa8w87a6ZgrX
	 RR1yMctxnJSE70nNWMvZXszuYrMpHU1xphRE5dGA7IWs/+ZUyRhYJQoEo/y6Qsremd0oM
	 hKo0hFZiLyip+7xGgidXjN0n/uzUwegyXdOhym1+lvlhTCSJ/avNBu5Wfbf3dKPpa79I2
	 poJ54Ma1Os0v9fQ66SIxw+WKR5FtSP78iBMxS+zkhRKPWSq+/jI9LKs1MAftkY0Rajmpj
	 PVPRp0jUfykSZ8Kwa+LQVYWCrEOrAZ3Sotq1FHElYvI77/J9EJcSxYAvKFJ+ROaWcSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+L2m2HH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D52606A321
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 22:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D52606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+L2m2HH
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso13237322a12.0
        for <patches@lists.linux.dev>; Sat, 28 Nov 2026 14:26:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795904781; cv=none;
        d=google.com; s=arc-20260327;
        b=n6KsbSzf2oY41gTCI3NKqgJb3nPJWOc3kYhLQ4A+0fcyc7qoWdKvbM4Wkc9RrK8S5f
         0cAaOFvGu+OAUt2pz5/YZEQ/HkkFK+eDtvFJTMn1IgSJbuOxO3xLK+X7WNCIEoRxdPaH
         i8eqVjyIJDmgZXD2qbQ9/S3iiyOWRHb1zdrStjB/qelp3sL8aMSh4V55bcKOpVmhZZm1
         H3/9ot0iWhdDMqV2+oRZQ+sxjkRziy+OwkiHWqx7g+NeT+XH/RYGWUqbT0y0oB31gWXP
         bkKXIhVuyEW7ahFUkO55Hi/SbSOSjqDYNXjOEBvjcUAJl2wk9fFIwxgxlGaV0GDYPO8z
         C43A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
        fh=Wogm4AwZioFpv42OcRU2YYO2ZPC9xiwRTFRqUayLE7w=;
        b=l/5vwHh8WLxOwgR2Kr4eKBCzh2DbiYbfBgOEmba0wcQS4XYWlvv0nsXFWu9voGjIaJ
         Ai6TiqnuziWJqk91hKhzu/vPQhqc0hoYGnNHxY7zrteNqAq8PATYpXD2iqOAUb/w/KpE
         ooXbW5Wt/6XOtKBGDG/wtwcA2jOcwzbtBaEp0MxmxweQ0/xsjh+wwmf2ON0I4GQKq2V7
         cicxXQoBZMTlm7tK2a9h7mxO1S3ibadmLYSJOyH7/sbZc/RI8K27biY19MD6JLJ7ZZ8X
         HtxkNnyFALv7hHI26fSE7psJFkLFzBVzAkK9O2lEncqCnX9FGeqqMCp5fcJRj4Sr0DFA
         TOPQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795904781; x=1796509581; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
        b=R+L2m2HHP8oU/0yNrX8pfX/4+pJLl8xukYSaM/4qditzuhLiDKRHT/GF3s5wgbrtDR
         E3n40awtKYUpJugP9QQgcPkHm7LEjxxd5ao7UHBc9PQ/dEQ1RB8BZTILwUmCYqEONdaR
         XkYo+W7UszSZ9LX1NZZX21s+0FOyTxfx2jsplcrn1cAaV5nVG15797FyHCfd+YxJiz/H
         OjXpSzSAL75X1rcTJH7elh2y0EXLrTI2q1gwS5sPqR/N7LQ3dYKPh7ZmoHBTWFAs8eQj
         h+IEiehY5OnHOPLubK6VG5SQwFnrWd2bI8tqNkfX7Mn07t6Pc8glXn2T+eg87ZB7FDXB
         O+NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795904781; x=1796509581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
        b=KoMh1xMed+HrOkFhsBgCvjalWMLquR5dVtkAsY+Xmw/idKlTgzU6v1jY+6bCmEZpAQ
         C0wMfieS0TugzuJ1B58yEGSybd3TvKJzYJ8kbgRpV3QXwuZkHzQX+G4zz4CEDNOk277y
         S0G695pdcKl9cPTt09TSkZBWQcTV2xxZEj62253SiMWa6Y8gHDnkqnY/N2P5l0L06Hnp
         QN+W8jBxsvE0kxldH5cjWKJHWfyAWHcTqphZ+AuuEehMHIovJCBBIYZr+BwWMj5SsHmu
         vY+8/1vadKHAh26+h1cAyR3u0wu+/0clu+VxMoxPmtYTOAp0aI22VQNoZmkpPzIhXKEF
         e7uQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Xq5eCkrYSrKmTXyPM915/22OZXGi8oG16mzcPZajWs24JK1diQDV0AOlJx1128qeSnXqYPj8@lists.linux.dev
X-Gm-Message-State: APuU4Z/ijZkgwYw72tgJ7chqO+j5VqXsGkvrbxhS9UPBp0JTNXwcYz6k
	m/ZzoCveuAZe0fXLyOt4hv0LqgWBhCOlQDyM/KVGSQ+lYp/PHklVwmZ0i/dXv3IFQDZ+M3Y+tu0
	Jt/jKqelPLUofQPGHhfFFNnngjQBGvY4=
X-Gm-Gg: AZFdTZdxwPKbfEbZZUos8tiO/ejALU0jgFciGUCMSpL1d68lzsiZkTxS5n57gjrJBUA
	BuJ5dLtAQq8VFpc1yJUnjA5slBdkFjUw96HSEbWg99FQ5KNxJBlXo/92CvucSH9j4UeMPDaFedt
	jaV6HLhAe0gyCN0A6Ll8lp/ruOsIhdw7inDnibUB9d9XbAIiXhmLllG7KEFC4pURkFDBVBsoSku
	GMO3l+SBCzPcZaG05On5M5HHsifE8rZTb0xpC8fcR74L5E31gNNFgV4G54B0t3CDT3qPs8fEaLY
	CQa8UBnNzuZbVaFEVhR1J32SuZtSaQJQZvljpmuGbMULMph8++dhoRM6wTOlsxoUPcrk4Chd6gi
	OMoQthUzDE/zuj4pj/3wlBn+Un6ML/AUGqw8PO/iCs7gn1TlLbqPVbkKb9jxdMdsfpagASg==
X-Received: by 2002:a05:6402:90d:b0:6ba:6f74:981f with SMTP id
 4fb4d7f45d1cf-6ba6f749c2cmr17326260a12.15.1795904780652; Sat, 28 Nov 2026
 14:26:20 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125143849.205329330@linuxfoundation.org> <20261125143856.607580328@linuxfoundation.org>
 <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
In-Reply-To: <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 28 Nov 2026 23:26:08 +0100
X-Gm-Features: Aa3M54pomBX6sT0UndE5hF3qGu43BclCCfe4DLd6xx39DCFbCQlkTAqBaXCZpmg
Message-ID: <CAOQ4uxhOsNBBKOwqWis7ykvC=ARZ7x-D6RVuCaa97CBWzpW9+w@mail.gmail.com>
Subject: Re: [PATCH 6.12 320/816] ovl: allow idmapping overlay mounts
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:30=E2=80=AFPM Harshit Mogalapalli
<harshit.m.mogalapalli@oracle.com> wrote:
>
> Hi Greg/Sasha,
>
> On 25/11/26 8:01 pm, Greg Kroah-Hartman wrote:
> > 6.12-stable review patch.  If anyone has any objections, please let me =
know.
> >
> > ------------------
> >
> > From: Christian Brauner <brauner@kernel.org>
> >
> > [ Upstream commit adedb6a00a1e4c77b1de9ea1f63b5008ad0c21f5 ]
> >
> > Now that every overlay inode operation honors the overlay mount idmap,
> > allow the merged overlay mount itself to be idmapped by setting
> > FS_ALLOW_IDMAP on ovl_fs_type.  mount_setattr(MOUNT_ATTR_IDMAP) can
> > then apply an idmapping to an overlay mount, exposing the merged tree
> > under a different ownership view.
> >
> > The composition is clean because overlayfs already normalizes every
> > underlying id through the relevant layer idmap when it copies
> > attributes into the overlay inode (ovl_copyattr()); the overlay inode's
> > i_{u,g}id are thus "overlay-final" ids.  The overlay mount idmap
> > composes on top of that pivot: it is applied to (getattr) and removed
> > from (setattr, create) those ids at the overlay-inode boundary -
> > permission, getattr, setattr, ACL owner checks and inode_init_owner() -
> > while the underlying layers keep being accessed with the mounter's
> > credentials through their own, possibly idmapped, mounts.  The mount
> > idmap therefore only changes how the caller sees the overlay inode and
> > never widens the mounter's access to the layers.
> >
> > This is deliberately the final code patch of the series: only once
> > every operation honors the mount idmap is it safe to make overlay
> > mounts idmappable.
> >
> > Link: https://patch.msgid.link/20260615-work-idmapped-overlayfs-v1-6-73=
81632aa402@kernel.org
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> > Stable-dep-of: cb6c084182d4 ("ovl: release the upperdir/workdir in-use =
locks before the umount sync")
> > Signed-off-by: Sasha Levin <sashal@kernel.org>
> > ---
> >   fs/overlayfs/super.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> > index b0cf671b4200d..6a9db5b742598 100644
> > --- a/fs/overlayfs/super.c
> > +++ b/fs/overlayfs/super.c
> > @@ -1491,7 +1491,7 @@ struct file_system_type ovl_fs_type =3D {
> >       .name                   =3D "overlay",
> >       .init_fs_context        =3D ovl_init_fs_context,
> >       .parameters             =3D ovl_parameter_spec,
> > -     .fs_flags               =3D FS_USERNS_MOUNT,
> > +     .fs_flags               =3D FS_USERNS_MOUNT | FS_ALLOW_IDMAP,
> >       .kill_sb                =3D kill_anon_super,
>
> I ran an AI-assisted backport review, and the finding looks correct to me=
.
>
> In 6.12.120-rc2, this backport commit adds FS_ALLOW_IDMAP while
> OverlayFS inode operations still ignore the overlay mount's mapping.
>
>
> In fs/overlayfs/inode.c, ovl_permission() retains:
>
>      err =3D generic_permission(&nop_mnt_idmap, inode, mask);
>
> Upstream adedb6a00a1e uses the caller mount mapping:
>
>      err =3D generic_permission(idmap, inode, mask);
>
> Previously the VFS rejected idmapped OverlayFS mounts. They now pass the
> gate but can grant owner permissions to the raw rather than mapped
> owner. The mounter's underlying-layer check does not replace this caller
> check.
>
> Please drop this standalone enablement from 6.12.y. Taking this
> prerequisite commit to 6.12.y 21b9aa3b8025 ("ovl: handle idmapped mounts
> in ovl_permission()") is insufficient; So lets drop this maybe ?
>

Oh wow! Thank you Harshit.

Greg, Sasha,

Please adjust your bots/prompts to never pull something like this again.

Backport an fs_flags change commit as Stable-dep
This is seriously wrong and needs to be black listed.

Not to mention that the so-called dependency is a trivial context diff
that today's bot can easily deal with.

Thanks,
Amir.
