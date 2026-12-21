Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875949;
	b=I5TMeljUUj0Mtnb1VaySYdWIOt+DE93sCUfX45cpWrcmfvil/QywXU4cdsK6O1T3lnZe
	 OmXc3WsefKhy+bFGkpyS+CHo9pgJJdAinbTmEFgSYd+rRgrd7nAPu9mjQm7j2vGFE8eu1
	 BmxxQpxRF3fTY1ktm/qad9EETrmWw8cGiRfSNT75P4sOhiESrhqq6YmczEFJ48yiGa7Oj
	 w5iYomDAjdNHQex1jrxYPHofGwfqACHFrm04vGNNnfJi+8n35scxwLjia615sY6eIEPgn
	 vLBgpL4+2VtUAZefxxvoccGlDDURRUDGvlcpOLiISJPvbe1Gm/B0BXpK186POpyFiWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
	b=Wv8i2kPbZnEnsVb9NXULl2x8FmivswhLlpIvcnfUbTOwf4FY4+bEb4If2Hd1Toaf+paE
	 /PkHOxjXDZOg7U8fX3pfrd+RcWelPkkVl0g/KeqSX4OhVF2RIZPHR/ppUrO1pEO5dWxJv
	 4TS+05kWfLKG3pFPllmNsD+gz5L8DtU6BGHxGQ4eqmzS/BBYRwYhpxgaZ0uFsp+3WTfl3
	 VlLt1C9DG0owBSWApVBW5Ygjz4k7NGzFzM7z6CzWp0pXpm5y0+LvBmy3BeBtaAP+AZRyW
	 /XvdK089fouoEXSSs2zJk5ToEkEM45kpXCCzedlZurZ44BMqnK36oDYHAzfCPYcHFcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="tHzW2/RD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDC6606A692
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 17:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDC6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=tHzW2/RD
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so3448666b.1
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 09:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797875947; cv=none;
        d=google.com; s=arc-20260327;
        b=p4FR3eIC7qbK94HtsbkkQIgDvGdavNuoXA9jUKgoECqzG0LNHBi97aJkaa+VYwnxYt
         C7ALrr93Q58IXfb+sNdGkwFxC05is8Ouyu/agj22czJy3V73T2Nzz8kdOa/7GZG4+7cj
         hgFygAyYMyNqJiuMf1ekiuh4YL2TACoFxTgVlNQFHa1NW/NFX2CarUcCI3ykvXTj4tX3
         2BRyg0GfCNcilx9l+DI79P8WPBMV4VKs3eC1WtYH/wV2SmIKj7MgJMCMLzG1bMX/w3Bc
         QtL7lOmPX1CQeZtxb6FlApY/uBeFmFq5hf68Xnt4tHc2X0+pXIBshoQ6RdHM1H5vY+K4
         Gp9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        fh=3E/0z/2HiBi3RYKAllKwv5VB7bskfDOEOSGszcMng9w=;
        b=hhvk3jPSPUm6QVYChkGlE3uN/PkVbLK0hoMBg4qkWicw7DPiajKgEWiL24yaTG8vOt
         v0tZKq5BZjKKn5g/X8WjBnQQh1+avwrqus7Zm1nI1vcIvz6NE5pWKq04Niwd9fTLCFQa
         RMoJkZZ67hhKztL80I6f6qiO+XywdtqYLrVghIgfNWoSMKhgLqzOrJvFRvTq7Zo8lbPo
         saYjs+5Sc3GFM457O04EiFedN+UcgazJkoYBLqeN7N6XFd8p6CL+pW1/s1HzUkf1wh95
         55NKLDhCjg3RqWgcoQBJ56AjUs/NZ9hEa5hjlI0lWXKpLNOSCNV7Ynlq4sjQky9yEQG3
         6JUg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797875947; x=1798480747; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=tHzW2/RD8b2l8A0wsyJjY5+7lQGs4zPfOR1O4RZtiraj7Hww00qFlGW9Xtgwlx/joB
         Q/kJY9PYrRDuZsime6QBZUqV+0ZwrZGPYeG7l75tdq8U1KqVF1fCXyuFCyvipeeL1VG2
         QYorKHtC4jBtM6QmTuMXbB9KSDliMTP1CMbEPzAP70kvkNi5cMKW+nbwqQ7E8bq9gmcM
         hkiGvM7/326IKH5RMvbe/ADYol+S34f5mvlXzkyzo3spau6bbjXa1XF4HMVSIE+LF7o+
         ng4an+EGRGe0jU8JeV57ivtkSgPXvbtSMFJeQQOfkimrR6zQq7JC7vAYeP2pDJsV6i+Q
         5QTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875947; x=1798480747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=eefR1iB5lZ61ZTR5cie4IdiRyS5EEPu2wasa7ym5mqOiS7AgqWDPLGrVirk3IoZ7Oq
         zjyHJcjpLI99cdYD7wTxGbTbjttUMzT5Veztl+knjVbz1Hzgb3b0+ojvrGICDzXOcCNK
         Z35D1z29m/feFdP85NTbqQFUOjKzFMRDkcdld0XiHveqSpFKNt40rgn7Bof8iHfT9i/X
         25xa6rUXMY1FLCZeLG91PdfCkSIiXMI/JjIhdSGjTHwcYW16DuRq5bd2uki8SqcaD++r
         KzS9M0854CDz6gv3uFO2sLc63ENG3BWPd6LWaMZD9iuyHUsyz0V+uz5RcOFYYCYPibvp
         Yv2Q==
X-Gm-Message-State: AB4q+uFLzamtDZYfnRFNaco5pTb9rBw/L8oibU1y8hJ9e5oJdsOt5cxI
	TkWombgYAGCvXbxGVGeBmG6mUEVA1HXIkCPXlUadYulK5BMQFNzSgS2MFEGz75OEyq2z3vFd/aK
	4t/6147pM0C7vGjXQuL1NpKxlE/LcFbJK7LPy23jKXA==
X-Gm-Gg: AZFdTZdedARIY1vAYoP+kLmRxdrtN0wBrL0N9diiGIBJRd4nocIBnuu+qlExTHbfjvg
	t3NPAZXSOqGKDpNCGf4LI9VwqmlN5p7LeTnxFl8MYPxgnzmsMm3eSZwtAVmke2r4ZvRvDWeUxMp
	EWggWK+f9gSy29Ndcth71imKHq4zddN/iV1Kplui3i7hNFAmB2a9FVqD04ON42vq5qJ9qLXLCG1
	szvJQR7HMKPK+yXUEHHCWH3ZBKlr8oLx5L0V71Sa9a/CJeK6NEGSI1d+Axe12VxPXA8/wIWmSct
	kKVeaoj0mZxYEw3Gdxr+a9aEYBY/O8nnhRHW6GA9+Qmy3+BBhSla/h/AltFoS91lpU7MCHBRruq
	6RwoIZQ9RvTX9QHbKJLqWTBJet4cgk4U7F4bmI5+j7dRrB4AMN/dYFX9vQVdLrmZRQ2WxnyVEq5
	c5zlPo/P3AXDUTbg==
X-Received: by 2002:a17:907:3e20:b0:c59:9709:f357 with SMTP id
 a640c23a62f3a-c599c1fe8a7mr420570366b.3.1797875946769; Mon, 21 Dec 2026
 09:59:06 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-1042-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-1042-sashal@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 21:58:50 +0400
X-Gm-Features: Aa3M54pZbGK-Xj8D0PZi3a4wB54-e167Y8LqdI0rynaDpHa_w0PSOGqr2qGB0hk
Message-ID: <CAKTNdwFvm8yJ5aP3e5Vek5ZSNFS1JQLCmWmGZNVrrvFrNJ-FvQ@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for BQ28Z620
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, sre@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:45=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Alexey Charkov <alchark@flipper.net>
>
> [ Upstream commit 5d32ee3bff8bc943095d04e801e1b45f1c695753 ]
>
> Match the BQ28Z620 under its own chip ID so that code touching its
> relocated data flash can tell it apart from the BQ28Z610. Reuse the
> BQ28Z610 register map and properties, as the standard commands the
> driver reads are unchanged.
>
> Keep the 10 mW scaling of AveragePower() even though the BQ28Z620 TRM
> lists it in mW: readings on hardware match V * I only in 10 mW units.
>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> Link: https://patch.msgid.link/20261002-bq28z620-v1-2-bdcc10d42519@flippe=
r.net
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> **Backport `5d32ee3bff8bc` to the checked-out v7.3.6 tree.** A gauge
> identified as `bq28z620` currently has no matching driver entry. The
> candidate supplies that entry and reuses the BQ28Z610 implementation
> already in this tree. A three-way application succeeded across all three
> files, and both affected driver objects compiled with Device Tree
> support enabled. [Verified v7.3.6
> patch](/tmp/bq28z620-review.kCpsu8Y9/bq28z620-v7.3.6.patch)

This patch is purely new device support, and nothing in 7.3 should
rely on this support being present, as far as I can tell. Doesn't
deserve backporting IMO, even though it's trivial.

Best regards,
Alexey
