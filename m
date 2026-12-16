Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439108;
	b=U/y97hakyqPjUJRjFWB81Ae7M7JKgK5MhigB4VbYmJY0/HWjVnz83uBHGPaj5nlRFG6y
	 +GOrR3U0oEy9xQHipmRFY0glWi8OZWdqgg2bH/KxR/FzrqkqAvqmQYrsLIuG8IoJ67hlO
	 NwrWBxeSAXPsKnQMMuNNA0HkYdPP3BRuN+LJkuilwl+xnUUgpgxgR18owYuiEw2cwZjwo
	 6pFGYD3LAV5uEt7urkkIeIF57XviTO6Dt3+awX49pndRWW64ZPjQN8yX7JgTboNGsZM5j
	 nLkzOQsPU68qv91smCDEbh+0QQmeMqv/twPOLqbx3OO0/59orDEymK78Ds9IDSKyZcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7c52Hcez5tXkfYqC9mQHQg0DZB8RKCbMykCTew0ZZpI=;
	b=ht0f5YUDSO7P//HCovboG0+oGOnivMUXNpWtue9xYCWgDYpRzVzyFk2o2WqOA1+A3xjJ
	 Qm/I3p7R9UxR3itnoL08nWdqbmKtLY5jofFXdCKPsv2wGTDkwtWBRQQ8tLsh+CGukYp8f
	 f5Fc3JrTN0hPZRIrw8aPZKWT4QIiuo4GkQGl6k+n+ThqpK9h5WDpQLofNjrjuFMYbnlrV
	 zrnLJHXmUaGtrqg6EWJhlAXC/cEPaMXCU+bfiZJM+jiqw06rg0EYacgTUxdAP85RSXcLR
	 R3VtobmIj/7IYhYmKHbh+t2XmzRr0Hz2jsSvnzfSEHJt2e3gtP8d1wqYzeDpgtdcezQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QTQKV0I0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114F1606A322;
	Wed, 16 Dec 2026 16:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QTQKV0I0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26BF1F01562;
	Wed, 16 Dec 2026 16:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439107;
	bh=7c52Hcez5tXkfYqC9mQHQg0DZB8RKCbMykCTew0ZZpI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QTQKV0I0At81qnpWiDsC7hHmGUJfA1qwDLUcCN/YaLpHmPceAfHvJi/YdbEUZkCny
	 KCCI79Dz5+zFSdy1HhJJNLQqmVyexpOSFsQH13z9H0slhHJ5vKCoEVsIxj/atyJqrZ
	 JTD777Gi+XtzEebKT0L1zF16fhJMTU2Vt0P8wqo0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.18 580/986] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
Date: Wed, 16 Dec 2026 15:47:19 +0100
Message-ID: <20261216145342.801222932@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


