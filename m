Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439073;
	b=2L6HfsJs+3nB0FHNGRi17NggTNiNRPLacvRfdrY/QawfwhYnNyb+Gcx6pXbli1wMHygC
	 7IcFczistFQShv9PoYv6L23DfTcj7WpWDhnBfGwaC+5aFjQcBzNYJf6cLN1qhpAooblNl
	 srug6FHytTug/ekaAKSIpI3yiGnpzesd5aQXPFMwRk3rEWBGLMliPQOVczfX7vGKtclzR
	 PTO6QlObaf/82fvAmQPlsximgrN/WjENAXZ3kLOHXR3FEj0Kff1HFU+Owdbmoeu/DOCm3
	 vQz6gp59ItxWnsUOibOMnqJxd1p77ThQosS/7s1uOnIpcIHAGqjjszT06kyVhR122yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qIcE+p4SkaEDvFjoIeqVpNFnNHExw4vF4csKSPcFJLk=;
	b=a11GCneujWaLYkWm6tVFZlsMoKDPY5Xo6cELBpXlYTVLLx17Qk7VLPZ397ceKSLLGwrc
	 aaT+SHYc66Xc1P5iurVV3A3xXn9316mEz1SQLmdfw8BmtkWG/TQEV1QARZB3b/3u8pKj7
	 +dwEQUw7kvD8HUmv5u/EpujGAq18rBmuQiLRj4CowEA3LLXPUSVdphbe0Iw4VDsKFd+i6
	 mpKYCIHJkM/13cKyXUmhUre71TuA2R70eNpXGaNmKICVOttRkUJNUwzX4JRPoLLZX8SNn
	 0l01ljkC3fwvMJPbHaMq4r6Aun8zzfajLE3L3ZSknauMasopPglozS/8GwUvSvfIFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xK8uIGkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39C6606A338;
	Wed, 16 Dec 2026 16:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xK8uIGkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFFAF1F0156E;
	Wed, 16 Dec 2026 16:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439073;
	bh=qIcE+p4SkaEDvFjoIeqVpNFnNHExw4vF4csKSPcFJLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xK8uIGkT6V5axqXsVxL3SPtfutReZmOOJBfmJ/+pmHkKV7J83+RD5fs8W9fVwRKOX
	 KwyQxnGNKMRFnq4aREc+mij0bW8nJfomlaRXjI3Y+1go8XsPEQsemwxqQ2b+smoBqx
	 0WW6thlbReO8sWFrci1Mm0AOJTq2tg5OAbSTKzR8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jani Nikula <jani.nikula@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 569/986] drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk
Date: Wed, 16 Dec 2026 15:47:08 +0100
Message-ID: <20261216145342.553611343@linuxfoundation.org>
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

From: Jouni Högander <jouni.hogander@intel.com>

commit b03f2f48069e9a62176e82f732c5645b5e0ced9c upstream.

We want to apply psr2 disable quirk on  Xiaomi Book Pro 14 2026 with
differing device ID.

Fixes: 5e79af5db00b ("drm/i915/psr: Disable PSR2 on Xiaomi Book Pro 14 2026 as a quirk")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9575
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Cc: <stable@vger.kernel.org> # v7.2+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261118110220.77370-1-jouni.hogander@intel.com
(cherry picked from commit 5bb277d94021fc6d19934a11d79333b996213fb1)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_quirks.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -262,6 +262,7 @@ static struct intel_quirk intel_quirks[]
 
 	/* Xiaomi Book Pro 14 2026 */
 	{ 0xb081, 0x1d72, 0x2424, quirk_disable_psr2 },
+	{ 0xb080, 0x1d72, 0x2424, quirk_disable_psr2 },
 };
 
 static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {


