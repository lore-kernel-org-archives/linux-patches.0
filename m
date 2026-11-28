Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795905598;
	b=tHBRlkQWZ+jXG8sXQe/EOWJi4VspkWuMTUvEJIxsAK77RO1kQsFEJ66z/Acw30qp+DZv
	 JTf9BF/8a41pDtHQZHgaE3UvixlXfRTINCcyjKv1Dxe9jUksNZJoouY8949G5GS4Lc3ig
	 Jp7Mw8JbRP2p3UP+nU1cHZ/SU4UrzMs+bRIM/oYh8UJv5qTlhor8aW1bISMAIOYrIwNx0
	 yOmzYHrIWdZsAcvQ0P3JOJt5nfw5e6VVdRIZRbQ313gZAgKRccyrAhMWBIMOH1DfP9IFQ
	 V1WuvWsnk62vFJMac5ndS786bYe7qim3Sbp9+ScTk1m31CDAwgbH8owbCmRnHnHs6ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
	b=sMODXd732QsvE1JeZO8bQ4XcQMm40HhIKp0+WVnteDkEHtSSJtrZBDgFLdRZleu/qzp6
	 CSu7voRel0j/O92jzUMGFRV9Xmc+HUXiwmpWwWBlY6Efnry5UW/i2uaX94R5FxyzypyFq
	 RP3MEWLda2CQtpV4RU/5aRdIAdPr4pdGc8oPtjGY9nvQznbDspKEZlCJimpjIgVfRertP
	 pKRN9Ov6sTwhGBsMBR1aXn11720/LjdnA2tIz8GFU4BHpSQVYnDl52Em5lzchYxMcF7Wj
	 PIMPx3HJ8PulT/G2hbv+ALKZrDQwRklIg1jxjkjgVEmgdQUAiuuZKzEWT8NrzROk6kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnX9+Ms;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116F4606A31C
	for <patches@lists.linux.dev>; Sat, 28 Nov 2026 22:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116F4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnX9+Ms
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so10182119a12.2
        for <patches@lists.linux.dev>; Sat, 28 Nov 2026 14:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795905596; cv=none;
        d=google.com; s=arc-20260327;
        b=q5cHGcQzK7jUUI+W7R0ZS+aXWTeOaEqsboIApvyiZRSdNObjiKhqqRLfBInugWxpm3
         xRmiBjC8XoP8k6mgLkGuhgsStQFmoJ/K1wPuIlQNV0an2ggq0iwaowQwg7Jx4U2GNsX2
         lqup/EQYLDHe0QqVsfs5BG4FhrHSCcoGlwJTvrBHC1rqS/Q5wRhsfMz5HmGVWQluaD70
         uyPzyJOjLLpbOLkeLJ44t8/WJRSLjb/R6eVFDi8xyFt0+nhs0tTRxhXvgutuAx2VKxaQ
         jsK9cCQgpXmt371edsnA5t6ih75mmRjjEYZ+ymf6oPxzzF0VNpXKhHLtZkJTrtAf7eLP
         UMHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
        fh=uN3uny/Tery7ZETp9X2SKlzsuOo6YJe7YT526v7Aqc8=;
        b=sr4wh2VAQ/nc5Uw3Gb9vUIsLKx6n+Uh8UxA92m0F4GBbHM59bFYRd06TgfDC99ppon
         krXxk5onTB3fI7nzvo1YFI7jQqZtk434uy1Gk4OMubGnWD6yxBY2cYfODmGK5HQtsfLo
         ov8MBpIw4aTFkPS3FzjUNFOMWy9Ok9NyISS0my+HtgToY9v+2G81OTFmcDJv6/kyql2/
         luXjIyRijAw7QXfe+gjEWZnHMcUaEpYGdR2hBC1IQ6qk+/nI4CM5V1blINsr9xsfgapq
         eGpoo//cORzO3yGsojbu1FuG5agwk3UgQDoom9ltiZ3mnv8JcSkNprOyg8lrPQL1lxlw
         bqgg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795905596; x=1796510396; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
        b=KQnX9+MsiyFYYXgAgSWH/aR/rhLtRs48MRJI3DzcldsiHs1E9xZ2+3tpwRAsskGD8M
         Tq0RVwz1dYEtG6e52RkAIL3SQYrM5LpKxguAglpZi7E7J+4ZOurRAHgA5ivKwBfRcuG2
         dbc40fRb0UlrmXEzeByZAeHX2aquRmrt2afJzaONSexYFmVdpUwPDSYrMI8kv8NdzGTW
         FsrPmdYNb9DWnTuCZiOP0NUa1dh1Pax3jdNuBeN853+pXnRRLPrPZpdiZKWuHzGiWi3j
         zsNdlc06Cib7TdN9/Y6OMZmUrEUuYHmLKIF9bWltfmprlnorbwdd5CeK8jmM78Xg2Q+O
         h7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795905596; x=1796510396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
        b=HfY4e7fuwWjUnM2H61oX5CmhRavGoyTGeMLhWg+IhtLPOH3EsNOdU66N8YawIBajBp
         53YdYSQHo08VHzBXrj569UtUaRsiXs3cZzFjMw52Zj3TyB/O4MH032+A7rRQAMepsM0h
         SxhlxAGZl7Ni+WHvmfj8vrWLYwy8n6J/VE2SOXknGtKPNyHJiwHu8ltgrQdu7GPNH+LG
         FoufFFP1GBfjUzxF42vPL2dfnFC0BEJdi4Fg78XT4ZrqSP3DZdJhCVnyXQAMBUziLoVM
         uYuwjUmdfTZp3zMZOW/3AIhf0T2mOe37eId3hW5ivElpsVeWsE4+QFBvatxtj7Gdolls
         faRQ==
X-Forwarded-Encrypted: i=1; AL+hErG+9skZMtyZmAEM3S7USmkh9wXowiMKdxchUecRHShJOeIj23YUFR4TZhAYwVAHdVOb5o6zNpHZ@lists.linux.dev
X-Gm-Message-State: APuU4Z9rZnqt68txExov513N+X/2eQJpk6OCI+aV7gcW26RK5uaTurj0
	aF8oQBqCwo7gEU5iXwM/fDgH3oZJ5xxRkPgV4m4UXjQXqkylyDHYMIjLDH5z79qKgX7XAL4R3SC
	y7amyb6HbtRYnFSVjI3opnnHCRKnnCMxSWDbn1Lg=
X-Gm-Gg: AZFdTZd7ORbxRgItxEznI1bgAMrTkmtfTTF1BpGWxjVMWrCAXS2j26BPTKBWx6setmO
	V+rMtFnT7cKLlDa23/wALTjBLVZR6UaFXxXoi1fonJ8/xECTsrGcgzvoDncr3wsvMV1WRuMXerx
	T6Qq71JihuXYOurA2P+0BnbRoTewoY52p6pd31/gdYFclWLamoVBsSIWXPHXxpTZbuFp9q2P7g2
	1ZSYDV+bt05k5lKcM/Xk/aRHX+pgiNBPf0SiuOcoxqIebacKVsYdrjoHcQqNL5FRtycKLsyt6QB
	kBXp8C8zPnKFKCguycKX7MmtiWe6uidv3GhkB/D981+oT+/sF5DcD8181ouUcCquS8slSI4+i7I
	Cr5GPnB1dYtakc/tO93971ynDn2dzPEpwSbYW+7s7MguYofZx5Qkop960mxk5SFQzNqRM8w==
X-Received: by 2002:a05:6402:42c2:b0:6ba:b1ea:398f with SMTP id
 4fb4d7f45d1cf-6bab1ea3a36mr13840692a12.10.1795905595932; Sat, 28 Nov 2026
 14:39:55 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125143822.072087159@linuxfoundation.org> <20261125143831.890380138@linuxfoundation.org>
In-Reply-To: <20261125143831.890380138@linuxfoundation.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 28 Nov 2026 23:39:44 +0100
X-Gm-Features: Aa3M54rZ-2UkLwlhZSEsllVNlJgPms6Dv_0e_B8N_qhQzlbMf2Qi-iRvE-uuwYY
Message-ID: <CAOQ4uxivZ2RzuXePZdkXGzVT2Gs6wC-8uH4tz6eoYNJG1_mauQ@mail.gmail.com>
Subject: Re: [PATCH 6.18 418/990] ovl: allow idmapping overlay mounts
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	"Christian Brauner (Amutable)" <brauner@kernel.org>, Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 4:54=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> 6.18-stable review patch.  If anyone has any objections, please let me kn=
ow.
>
> ------------------
>
> From: Christian Brauner <brauner@kernel.org>
>
> [ Upstream commit adedb6a00a1e4c77b1de9ea1f63b5008ad0c21f5 ]
>
> Now that every overlay inode operation honors the overlay mount idmap,
> allow the merged overlay mount itself to be idmapped by setting
> FS_ALLOW_IDMAP on ovl_fs_type.  mount_setattr(MOUNT_ATTR_IDMAP) can
> then apply an idmapping to an overlay mount, exposing the merged tree
> under a different ownership view.
>
> The composition is clean because overlayfs already normalizes every
> underlying id through the relevant layer idmap when it copies
> attributes into the overlay inode (ovl_copyattr()); the overlay inode's
> i_{u,g}id are thus "overlay-final" ids.  The overlay mount idmap
> composes on top of that pivot: it is applied to (getattr) and removed
> from (setattr, create) those ids at the overlay-inode boundary -
> permission, getattr, setattr, ACL owner checks and inode_init_owner() -
> while the underlying layers keep being accessed with the mounter's
> credentials through their own, possibly idmapped, mounts.  The mount
> idmap therefore only changes how the caller sees the overlay inode and
> never widens the mounter's access to the layers.
>
> This is deliberately the final code patch of the series: only once
> every operation honors the mount idmap is it safe to make overlay
> mounts idmappable.
>
> Link: https://patch.msgid.link/20260615-work-idmapped-overlayfs-v1-6-7381=
632aa402@kernel.org
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> Stable-dep-of: cb6c084182d4 ("ovl: release the upperdir/workdir in-use lo=
cks before the umount sync")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/overlayfs/super.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 52d6f32a5a7c3..71ce12e203ea0 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -1611,7 +1611,7 @@ struct file_system_type ovl_fs_type =3D {
>         .name                   =3D "overlay",
>         .init_fs_context        =3D ovl_init_fs_context,
>         .parameters             =3D ovl_parameter_spec,
> -       .fs_flags               =3D FS_USERNS_MOUNT,
> +       .fs_flags               =3D FS_USERNS_MOUNT | FS_ALLOW_IDMAP,
>         .kill_sb                =3D kill_anon_super,
>  };
>  MODULE_ALIAS_FS("overlay");
> --
> 2.53.0
>

Please drop this patch and teach the bot to never
backport an fs_flags change commit as Stable-dep

Thanks,
Amir.
