Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441693;
	b=bWgZP7IuK2NxK7l+9uPDxZffATfZIUWc8Oik/NaNdt6D6vzZmIZyDJmFzLySr9VfRm2n
	 e8eyaohAP3NtpFDTpQhJ0dOL7Z3s2sy5S7qmfOERFSgzisLH9G9A7Yspw3vFoW1SAzFEK
	 1Y/q3pqooHFX8imatg61YoFesh2K4l3GJievsCQ3OnaDxp1lQBE+TrYV+FuZuPQg5um4l
	 +Y4TJQNTVjc2LIc3jbbl7+26cbWQdI2mOYg00F1j+oZPiPF3TZ9SV231ndOsfsg9qFyT5
	 ihIFcr0Nclh6rxXj04ZYL15BpeIzKaB5etXqYq7W50zDiIYw0YdLDaBaMHfVNv4Fexg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sTCCfSW80xgPZx999qAa1JGVk4UU37fFKFvuQfGk1EI=;
	b=1WCYEN3lKBXA5tjCvX+wT3SVsvtjgoBfRI2/d8agwlPU0yFnXDTiEEJkZEn1aYSnz9u/
	 l4yNAzk6W7H2tmitLl9pgD+UEp2NsqlkvdrSjonaotwcK27M1U8fKb68nrlJeohccsXbt
	 WP1RNOpE8sAS8V/SgI4CN82ULZbKiYZbgjq1PG31HCdcNd46bRlVCGfYD3CtoW5UIfMJu
	 QHsfqcaBZlBsHaJ7Eufcv8kQyYughOZqPyH+yg/hd8onEpTgC0K2bzGUdmTVGZGVT0SIy
	 tf1O+6IcZtuK58JEWIi4xNh2z1TYHuUT7gLEuqWak4WHsBWRy8p03x1GmhhRHas8izA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LQ/azSzR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB19606A324;
	Wed, 16 Dec 2026 17:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LQ/azSzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A031F00936;
	Wed, 16 Dec 2026 17:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441693;
	bh=sTCCfSW80xgPZx999qAa1JGVk4UU37fFKFvuQfGk1EI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LQ/azSzRVRY/TAuN7BLDimWarXabjwzMhHjbwBTzfMIq8gPoeLv8yjIQw0oEM10pd
	 cNx2pSpJLRPwI7xN80+OpK6WyknIcZqRZjE0TUfg9D8sm7AuCWw1p3tkNfKEhtTpYd
	 U63ITXj9irLfanBH/VC26Unua1/tbb57dp0Xowbc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.12 516/747] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
Date: Wed, 16 Dec 2026 15:49:46 +0100
Message-ID: <20261216145319.813565614@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1655,7 +1655,7 @@ nv50_sor_dp_watermark_sst(struct nouveau
 	//
 	ratioF = div_u64((u64)pixelClockHz * depth * PrecisionFactor, DSC_FACTOR);
 
-	ratioF = div_u64(ratioF, 8 * (u64) minRate * outp->dp.link_nr);
+	ratioF = div64_u64(ratioF, 8 * minRate * outp->dp.link_nr);
 
 	if (PrecisionFactor < ratioF) // Assert if we will end up with a negative number in below
 		return false;


