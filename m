Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989597;
	b=V9gS1WcnmDxgC0MbpcBcwGD+Dfwqbci8BONh4LJ3xwTBJc0uh391pup+soj/Zu6gh8JA
	 /U+qfaSe8rn7r6ELhIhxGFVaeoWXB5qkl+VyQ+2lkWiajsnIEgpXZYLRk2rCPChohX3oX
	 iD0GGiHQrxyoujeygi5eXxVRs4Ts3iRhk4DbgPA1p8Zl5FZVGKo/pYMsV+AOl6NaGtoe8
	 gx/v1QZcbQV1O2llqCvwxa9qOh0rpwfqgpZ+8Nek6u5JP89vIJQP2vBg0p5N9FjAuGO/Z
	 uEdBqd+Owx+wBvWtK9T13wzdbH/19w7uCPTXnq4uUAAbq5EfEvdccClU+2QuqwWJt0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
	b=XuGwAa5XlAzMnfyY0wzYlzLTIh18oYRl9low955NjaPBbGORLSTLDOk34qFhFlo/Xmhe
	 25jJ6bAX6l9LFDxqYASmSm763QRCS3VPN71EG3YnkxGe7AViQwVf+pBDG90OkWXiPt9Gt
	 BOcLLSXGbdOlfXVflLHRmftXkXd8KKC2ohJIP7zIIHYhckUwiqptgB+lxxnst1sTSLPHA
	 20k7BddcWspdqk/3nKWi+WJhrtqpIFFI1ETMQ+Oi3oxZJTLIcKwPbG51wKMcMFwebQfC+
	 6FKjJfzM3vgwCnkaHyG4AE7UQ3ZmzCdodcabnHALJiVzrNLaFQcxWaLDy5EOQWP2KRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=eYjM7Vm1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3F9606A32E
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 11:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3F9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=eYjM7Vm1
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55435ba668so149868566b.0
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 03:46:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989595; cv=none;
        d=google.com; s=arc-20260327;
        b=aTYZ+DGaaQ/jXXl/bDp5psD2oUzYN9V9Sqt7A4DnPpF2vm7maVsKDRCymkQz+4r1G4
         qB1kF9fN1QrIJTgA/cP0MoKtvr+Tnd5ZEL8iGnfPt1X6L2NHf2TesQG1OvdhKMpYvMBF
         o3gMHS+Un0D1RIrbT8ZqBz6veckf0ejYa0QLf0Orbif8mUHAPjTT+wO7UxANEW1kfbL0
         ckLHXtgxRhqJqwuqbXa59Lh/KHFTnyfgDOTzBWiQPLkMvRtein7CzwSn2bH4ACDGoz7y
         KzjzVHUXvEvyjbWK3oPkHOwMv/+umbJpIYzlivzoyhXU3qH2ZPai+iVaip6YWGRmYJpo
         IbXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        fh=3U6XPP/woEcV7HQcURLMk4RZejtyrnebgJEPU+carXU=;
        b=rnS1JKUOjs2e32LcneTxJvQR876gShPmvud3MXh0FSsR+f4JsLnTDuYOknjbDFQQYW
         haJ4Nf5scOMA5NDhpbdosJkOYrCA757CCQxqOC+jWk35UFmECC+hsF8AuFy4r8rReg/j
         0h+zSRZOPazfnZOqD6OezKBlEOA2RrQsiFZq47z8NKEE7uRIJpJtz4yKJAHvsVBwM4pG
         i/bfxHeJynYCHzqRNo2qkHwANpqveInbcv3SUEe3DXUfMOMgQnrazUaIt+OWfSOHxvtU
         sMHuoi2SLP6LF/X289InNeiuoxaHGRQbzsmOnGUrbwF8vN8EsyxqsNsqE5f3KvuWO1sS
         b58Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1796989595; x=1797594395; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        b=eYjM7Vm1DDTx8HanGyvFoG+LiaOQu/MjqzFEXGvrApluYt/UzOMfjfI4zeOLYf+1qN
         g8BYU59DU4C+oeex9DgP+yY/PuzRwcOMPXYwU2ImTSPxHOfAKFZbxEkwA7PL08McoDrt
         U/CIL62oABn63H7MR7zbYYzbVANlX5l5qxWkJyZSk2y1QkoauDW1uMtFob6fLzB2F7sr
         1OnNDISFhs/5sDdyema6UL5dcSCeUkl9QFKoJR86puBxx0mSaxSiTmum75gEEbwS1Agi
         SIxqWnVjSyKGkEmmG9Jsd2Tdu27lHUbjf2C39baBgtZ5jiHHtE0tG35SHpBo1AL+E/ps
         sCMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989595; x=1797594395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        b=PTk0RwJHov8cljvhuiyCwKdIL0CwqOT2yJZZlyiUGxKx+vXQHbIcY/LdQt/yPMnlnR
         GRXv2U/IPb1a7UAqMbuHmuWVE7Rz9uUnvxvJaXrwkXsOuplVgeaFJFsI2zsV0MBzPt8r
         rted3ZBq20i22pwszBzVzjncC4PHuGCbf4abkGARbsQaR/3ypkMhdrHA3mPIA2P6kcF2
         yySFHA3IrwUyEYugAQVoFWJH1g1d88YPp7HFareXRVZ2fgtCfgixYlkTjew+oD34k4jY
         hyIsmIHPt7v8Z402GDavaRNDpXKPJ54qY839uQ52J38IjLjxYflfpmeuSeh4nqtpchbt
         bPaA==
X-Forwarded-Encrypted: i=1; AL+hErF0EyRwEZta10xgz4TXuIdWzgXCMBgBkJzJFI2GkDJI4Sm7a5MjlpMPrOriB7/Fmiv7iy8cPan+@lists.linux.dev
X-Gm-Message-State: AB4q+uF1sK8/CafJsIC2ZRdoFKGV/9yA9UZ6cIfGWuJHTwdazto/JBXR
	Q7OshSaXahkGo9VTWsD8bVWkPMMkgUEb4lBNzTL8CkUGFQz04wV0N/CeAXuSWyA6pkbEXvANPyc
	ZaO4v1NPSWF+aho7zeKZZPkO/oGZeWwoilBDlio67Iw==
X-Gm-Gg: AZFdTZeYrDvR/4qvwYL76JMIgUjQrCULuPBR8liq/VfEIlcXNWUwdMIPL1MY+6Bwuii
	o+cskzfDj66KX+0RH/ekomLCs/aVGAUTW9hoJAnMaiXn71+SC1YAn63GLdCEPrvK6Jev4q8Ofxk
	YnX2W0g87HkxnojsyeyIeEp3x968/8EbBa1ZzurdjsMW9qps9bH7wdgDvYtSf5/YLSeaRj86IzU
	MbrR/ls8rt7M1ncuvJ1H4eiQ63451ioA105VSaWNLJDFS1mr7sakKmOIlaTzshPWASRK/1KEIqg
	uTzdGdAIrJ8bbw3aUa0h5QYsvAqWq+yjIysegNuRkWHpAN10a0QiF5lMs6E0Ul5gKzTzXzJ+H5L
	iRxHgqN1t8Y9RLTXjmyhXLM0+139HyY/Xm9qb
X-Received: by 2002:a17:907:cd0d:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c55d150c6b1mr151767166b.41.1796989594810; Fri, 11 Dec 2026
 03:46:34 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210134023.226654407@linuxfoundation.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Fri, 11 Dec 2026 20:46:17 +0900
X-Gm-Features: Aa3M54qVOraRAvpi34tALJ7YZH82ddo5k9iLV398F8aaN5l1Rq4rgN57VFDSnFM
Message-ID: <CAKL4bV7OJ1TuQuAhiY1LxJpqgWaEDEEDnvioFAC7vFppnagh0w@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, 
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, 
	patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, 
	jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, 
	rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, 
	achill@achill.org, sr@sladewatkins.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg

On Thu, Dec 10, 2026 at 10:42=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.9-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.9-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.9-rc1rv-g3bb2a594139b
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 19:24:54 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
