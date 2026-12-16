Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435401;
	b=nklW8fP4OSD8cyh6z1shGSIO00bCGiqN3Bl4/MHXpSMRdGUixjOXsghXK3sTTpbQAoAc
	 75ztySkqx3eLVKzfUV9i8cunkPBnIPKSfr61Hxzm4s2CzHI35eNC53BnljlqQ1SrCDwHb
	 QV3aHxSBczClLUL74VZ7wJMhFbqW5VuIq7XMauMhsZmoqDjon5qheEIqd3oUYS1Rk2bR9
	 PG/t+QBmJ1ho/ZzW7IlPOvevEMBNXgEnGFPy5drLIpaYwJAr4WxdqEnRkfb9TwKojrBqJ
	 qEfVi+iOIPzWUsqKyV0pWm00KpI3cq9CoTn87q6OWYFbp5k+Q6ryg7NvPuZBd6QS5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n09by6SlqSqHU+ZerAoYVvYYqEaijYEkxUbFUOZTY0s=;
	b=QsMZ7xs+1MX3H0ChKh6w9PyoiGST/5xmKFtVaL0sHEqGRidiIRClzN4OSaCyDOGla160
	 1dyBRS9XjXkh8ShePmmwpqpKWn7vAfudO7XQ6VJs207r79PzTJpYorw/UJmlGEKQBJs5S
	 0w0oQ5YKkysgolW9RS1AKHp8DBpacGBvNMr0nqA/csR3A8ov3H4oN/oPkHbRWjZ+cwb2y
	 PpjG2AHt5bfn0m9gVTACtafe5zJJeo1o0wh23OSLjKSDASCRq7FgG2Mwa8DYzls4MYPNC
	 Gehu+GNyvs830GX7wTOsYqI7+nALZzPVeCAzq6X1NkwrCcVu0l/4kvfAUeLu3isXKCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IIBP8NiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2AD606A320;
	Wed, 16 Dec 2026 15:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IIBP8NiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C4D1F00936;
	Wed, 16 Dec 2026 15:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435401;
	bh=n09by6SlqSqHU+ZerAoYVvYYqEaijYEkxUbFUOZTY0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IIBP8NiNNhyzoOuCpO3sd584iAOYBxV6tcRre2N4gXn7iN5N8yyqq5tg9sUkVFsoU
	 m+yI0fHd9hyI716/y7XuQ7MWsllNmZfiCdS2wPXwfg6Iq+pVpdOI9mV8P1CbhsTzXg
	 YYOqqXOc5eLEBpCXEux0Yevm8JUDi+vFDSDGWf9I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 7.3 0686/1124] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
Date: Wed, 16 Dec 2026 15:47:07 +0100
Message-ID: <20261216145359.920243682@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luděk Habarta <habarta.ludek@gmail.com>

commit 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df upstream.

The DP SST watermark calculation uses div_u64() to divide ratioF
by the total link bandwidth. However, div_u64() takes a 32-bit
divisor, while the calculated bandwidth can exceed U32_MAX.

For a four-lane HBR3 link, the divisor is 25920000000, which
is truncated to 150196224. This results in ratioF exceeding
PrecisionFactor and causes nv50_sor_dp_watermark_sst() to
return prematurely without configuring the DP SST stream.

This was observed on an NVIDIA GA102 (GeForce RTX 3080) with
GSP firmware 570.144 and a Dell AW5520QF connected via
DisplayPort. Video output worked, but audio remained silent
despite valid ELD data and successful ALSA playback.

Use div64_u64() to preserve the full 64-bit divisor, restoring
the original arithmetic semantics before the conversion to
kernel division helpers.

Tested on GA102 with Linux 7.3.6. DisplayPort audio works
after the fix at 3840x2160 and 120 Hz.

Fixes: 7e6bd6409b66 ("nouveau/disp: fix post-gsp build on 32-bit arm.")
Cc: stable@vger.kernel.org
Signed-off-by: Luděk Habarta <habarta.ludek@gmail.com>
Link: https://patch.msgid.link/20261127234126.4539-1-habarta.ludek@gmail.com
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -1662,7 +1662,7 @@ nv50_sor_dp_watermark_sst(struct nouveau
 	//
 	ratioF = div_u64((u64)pixelClockHz * depth * PrecisionFactor, DSC_FACTOR);
 
-	ratioF = div_u64(ratioF, 8 * (u64) minRate * outp->dp.link_nr);
+	ratioF = div64_u64(ratioF, 8 * minRate * outp->dp.link_nr);
 
 	if (PrecisionFactor < ratioF) // Assert if we will end up with a negative number in below
 		return false;


