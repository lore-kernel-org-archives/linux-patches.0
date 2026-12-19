Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797697034;
	b=kTvK6ICZaYn3mVQPz0Vx+VbIsfye/f/Pd27aTHZ1RUvzhWV8SZTvkC5XJ0ztkUTdPxt1
	 QPNe7aN0YZTuRQkji0GUywMtuV4S7SBsUiwshaX5dd+sU+a2MqwWEbq9hhD5p6UiZibOP
	 h/mwixdM/+b7iMsc/UKZ6kecijwKDDnY93YhOlnwOTkQr7X9sudEPb92r8ispoxrcmKUs
	 QGBgN5YTF3x/+0r3gWDbPrEjeL5CnA7HNdhDP5J8pi57MnVWU8HmX/wZFoAFrIxXxPcGa
	 rA6myM1DPCVQqx9Jz9WMnKUT/phP+TXJzlnnnpktEm73oO7RlzikR5VE5RkSy/sGGBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
	b=EWKTXW1lhhuS0yl1z2Z1D3a/D6sLvEx4rpR9jtlwzlWSVP5L083FlBnSxyGrT3Jc4AxE
	 RNMk6q1DchwoeVyvvsfqXgFrFHjKVeAk6HXBjbpQkiKm7JIl3pGde63gaVWYQ9ecL3PiG
	 oOdHVj+w/5HKPESo0WLMZvnaAE8u2RPOXwJJy+ln6r8whAowYQsUG83cbMKi3+h1u6Xmf
	 kJ/djJvBsDpE4gN3KeJ3uMyU71DWsh76TkLPOZ0IMvmFfwT3NY4d70JzT1OTDQv19PJ+g
	 W4Cl3Jf0jbmXvLOcEMmqOqKICmylpQ6aErbgil8j98fG4SBmb85Iaxg4ra1cZ1TMeoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEaLKsFl;
	arc=fail smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81D6606A333
	for <patches@lists.linux.dev>; Sat, 19 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEaLKsFl
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5848699caso18622e87.1
        for <patches@lists.linux.dev>; Sat, 19 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697032; cv=none;
        d=google.com; s=arc-20260327;
        b=YPZgN3Yxuh00MzQVoR+w9mAZ8kSTBtzFz1j6BHyoxrRW9crP8Pf3mCcGDtHdLqgpGK
         3xNchP5didOlfp8LbW1Vx4coO0yhH4iIGWp+139QsFrwwtLa5iDS/YTvGDUWCvBBCvUL
         OhFPThqTwnvnjEUb9k5/YNXoohQlyrwINTGXuQourZEztvM/hNjGdy4k85uB0LvPOloz
         DVuIFCrDSt2+D1dS6yT9dksoogDSVg7ogkNuCYF/wVP4lik6VITISwD7eLhDGxaf3nhR
         KAy6FfbmZx8f429PSraUuNHlKa/oIDdiJGSigtpPR2YGNc9X6crE8RjB2F3TKwYDsYJs
         OrCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        fh=d5Tpj1oIokqNIBaSV7kZV6ezFKukrhHNuJXSphKahtU=;
        b=dC0Q2NWvCIN0gGn405dLQVznONCLrrU/82e9EaB0RDiDlTwYp5t7AeoxmAPXc8SJCg
         RmUYeN78Scif9HykHbavPGA6M6xAyx52lypVco51yt8CZRWa6C+FVlrh6+Lbn4Ot1X2N
         RbpFA1YpJIWduQeZbwZUMeD4N4vrD3NFqBygd/P3jWsWvxH0HAQLEiF6YmrNpnA1uajj
         cMBY0KjR5P8Ut1SFK32c6WuLpBlmFWCJ2bopTe5gFuRKqT2JOkfDhAzgVYcLv0wsXMSf
         LzrXyoB/CpDFmDAQEZSwx/+gphLmdRyVLcQn39oojJtjOMSqb2l6cpyMJpU337cy4zuZ
         LOyQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697032; x=1798301832; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=mEaLKsFli/+2ya0qAxRm8JpIzQT3fZj3TseGgYF5mSdehWDm7PgNlGmLnbLwr326bm
         IHGjc3NhIdBkvsr7s78scd/E2v1NU8u28wmMgp2781o1OgwgAlVrtwfCBN5GRdwhpLI9
         /AyAocFpx1y4dk7azPrwFcy54NWsyg8YkuSJx83hk8DgG/VHFbXnuzjS7xs5HTEKNNIk
         C2RBJvr1zru4sPLUr/kXm0JWhkEVBbTRaRixMOzbmxVtryHcvG3/UJcuMlzi5sYCWyhf
         n8VcHLRJ8SR+Y/YtRdnMuWoYVKMqvgvNENNxA4OWBg8iqfNQWcjFc/lSZLEyg2yDTnEf
         tk0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697032; x=1798301832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=y7xI01gJq76yLluN7E5QZAhMFQHdI5apWSqzMLbUoSz+gXMJXyGKf+XW64opdVUspI
         YIfa7GlvKJYOZR7xDL7OdmJq9wYtJOohi1EmtgmoCBj9LYJXZeoBksIgkMmKSvC4trCF
         flcNcpcSaS3pxV4mMjEXEMgcZBOwdlAiXW0E4z0hBwflaHO/piQ3E/QNfWA3qpds9Ht5
         l+BrYV48ETkLPVnxLadopui34F71BSO1hocmOB5vZO6aQ64ttsU8fxLPJ/1k7d7jq1K8
         js7DyLhDp80ejXmCYaBEOxnbHmQO/dtSqpAR5PUQad9JSKWfdGoks8evfR54+DpaSEfr
         Fm4w==
X-Forwarded-Encrypted: i=1; AL+hErGkMIltiuIfJySVlhUdBwBJd0ix2R+kfyeYwzpqEnB0RX5q0GJX3SN2sq6dx/YvX4HY0ILtrzRH@lists.linux.dev
X-Gm-Message-State: AB4q+uFBBDk4cdfDCrMYZ4DjRHfrMCezyc+QRtjPoin2YYlByg8qRgwp
	Dv2dSOnA/Nyw4qwPzkC31KIyVC98wiys7pL399F2TzJlgjfXl3HFmKS4AsPjPfZPDhk6m8SbpvH
	NfkGPsF2GEg9VeW5ivbfTdOHzGnN14io=
X-Gm-Gg: AZFdTZc9BBwsU7Otcbm1OHOYZb2a5QqiQfQXZNEDDyhBqvuPkE6KpZ5Rr2Q/amyyNaP
	9gD0ryvRIPbCg87ApA2TxkPShRiIwMQ2PjYMaBqprC2BE/7pqaufVYM2yvpe9c8Q21OLPTqX3pp
	mq/svhCa93WSC0dN9NBUZPjsTmZozZbZjunxvB9K3s/1HN2SQoeMDsOp/d3sVhtVSnY6xdKqK7D
	Io+m5uz0HIdgdROBHO/6pvLEOlG9maWD9cQFSPMYJeBGqDxFRbDHqLxpAZZ82y25464rPS7/N5F
	uWy8NLEhZVizPYagyzF61QZfJg7ga+/rYHGYSr1DfYzhZpno5j4ac3+DvLkWxQlSqMuWPOr8KUW
	9DtZlOgwGQYfUS8ZaK5rgBTXriixMvtd7S5/tB0GRD8NCv1PkAS9P5eOIyqMzpk8dZhWc57iJeY
	7YPm4nqLG0mWab+olm0tLtD5Aq0+rr6Y/NLKURLNwzv2v++eTA8KPODkEuliJvOKg6sBCQbWzOe
	XOYDSmwUMChr4s1u6lOHBNhO1tIUQfOgrwAOzKCeDv+LqIrzm6jtzGU+TUfMbCG+Oj6R/AUow9T
	9y+hxf9BLVdVCKCoTPIugRnRipKalh2wM7EPsjKT
X-Received: by 2002:a05:6512:3182:b0:5c3:7e6a:2e6c with SMTP id
 2adb3069b0e04-5c58073a89amr452875e87.0.1797697031529; Sat, 19 Dec 2026
 08:17:11 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
 <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com> <20261219165142.0b80fcd6@foz.lan>
In-Reply-To: <20261219165142.0b80fcd6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 17:17:00 +0100
X-Gm-Features: Aa3M54rlxIOnWvhN5USZ5xyZOJWtH2heM0ZCMlAK8A4iaaG6H1brh9OY7svqhdk
Message-ID: <CANiq72=6HYu5qi3sp_qLwx90S_n7KoZpZper2u-WxR5D39BAhw@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:51=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> The conversion into a table was intentional: it is easier seeing it
> as a table than as a list. It also makes easier to use the javascript
> to filter it.

I was referring to the anchors going away, not the table, i.e. it
isn't clear from your patch if that was intentional or not, or whether
it was considered or not, and thus I replied here asking about the
anchors.

> The description is a lot bigger than the actual fix, and it was very
> confusing to read. Just 3 or 4 lines of text would probably be enough
> to describe what the patch is intended to do.

4 lines are not enough for such a patch: 4 lines is already the first
paragraph + link that just answers the "why" of the patch. Then one
has to describe the solution at least a bit and so on, so it cannot be
that short, but I will shorten it.

(By the way, a diff being short or large doesn't imply the commit
message should be short or large...)

Cheers,
Miguel
