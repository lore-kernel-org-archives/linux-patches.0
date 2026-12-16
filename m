Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438980;
	b=I0V+vxFFVgalu1IdWHgOAf9qukIQmeWJf5BO2xXqYyU1VBznhtpV54PaG+Ph6qP8Y9z9
	 YHrNNbf1gH+8ALexwBUNY8UnLdm32zeSpogQbLJSDd/ZjDLy+5W5T5CJlMsnbIDq8gTr8
	 B3vhdaGk/llGthgARV11ONiy+Ja4tojDXkb74EzlyPGJx9kcgRfMJ3y6kImu6HjcL9n3N
	 UXEPWOqracP00li9H9D78lknnsE4aISFxwReUEukN/3QUXEDdl6mzIHUFGrh6uVC5oW8g
	 2hl+BjwlUCu6DdaZ/yS785HwR1+DmE4jdobOb2VVefy8NB11eJqJK3pavwu8Lozqifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thZ5GqWqpeO3lMXKXSlEtknVs8EGTMKku86r/6/vB+Q=;
	b=aZotMrcfQUCZvyGGwAD0dXKQ7Ox3K9dXJwUNU7qJO7vw+rGTKAMRZg4FXuR8dJ52GoBZ
	 NAb7msttNfnIh9yoPPdqoTWnjD9zkp5ou8wiVZlVCEmF4E/+y3Fvt7rGmLock7Hb/Pfid
	 vUPDrVKQmr/sU8OH4VELpoCpSkOoAQEbrDgv8OSApMBib/eM6KTIQuopfaA+qhPrdpSh9
	 OMLoTzMyx1BtyWSaTNtMZeFN1GFPpAseGcbiPNPawBlY2zJZJTI6DSxJvYoxq4YJWicFn
	 yR0CwfXs2SVwIUi95jvQfBUDCBxHceALD5ESI/NtDKwiGuWecQokggJ+uUtp2mbUIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M30N0rSP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EF7606A322;
	Wed, 16 Dec 2026 16:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M30N0rSP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F301F01565;
	Wed, 16 Dec 2026 16:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438980;
	bh=thZ5GqWqpeO3lMXKXSlEtknVs8EGTMKku86r/6/vB+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M30N0rSPD5QndTbLY7aZJS47B7S6odjgRC/SzyKCQD2Iik4mPPIWnDn9YF5+yxZL8
	 YVxgyT83VlhesXPpEtA9EPW7C0fK8jyLv6+t9bgFDQWZs05nT1tFNutaa1Y03I1rtF
	 Rf2DYZRl3jn7soiEbgpzHlt6ThWL4hSVqLqi9egQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Calligeros <jcalligeros99@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 535/986] mfd: macsmc: Add new __SMC_KEY macro
Date: Wed, 16 Dec 2026 15:46:34 +0100
Message-ID: <20261216145341.786948223@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: James Calligeros <jcalligeros99@gmail.com>

[ Upstream commit b340412a3b22b60b5e19cce8726940c7b5b14439 ]

When using the _SMC_KEY macro in switch/case statements, GCC 15.2.1 errors
out with 'case label does not reduce to an integer constant'. Introduce
a new __SMC_KEY macro that can be used instead.

Signed-off-by: James Calligeros <jcalligeros99@gmail.com>
Link: https://patch.msgid.link/20251025-macsmc-subdevs-v4-5-374d5c9eba0e@gmail.com
Signed-off-by: Lee Jones <lee@kernel.org>
Stable-dep-of: fe9810da1280 ("hwmon: (pmbus/ltc4286) support building the sensor as a module")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mfd/macsmc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/mfd/macsmc.h b/include/linux/mfd/macsmc.h
index 6b13f01a85924..f6f80c33b5cf7 100644
--- a/include/linux/mfd/macsmc.h
+++ b/include/linux/mfd/macsmc.h
@@ -41,6 +41,7 @@ typedef u32 smc_key;
  */
 #define SMC_KEY(s) (smc_key)(_SMC_KEY(#s))
 #define _SMC_KEY(s) (((s)[0] << 24) | ((s)[1] << 16) | ((s)[2] << 8) | (s)[3])
+#define __SMC_KEY(a, b, c, d) (((u32)(a) << 24) | ((u32)(b) << 16) | ((u32)(c) << 8) | ((u32)(d)))
 
 #define APPLE_SMC_READABLE BIT(7)
 #define APPLE_SMC_WRITABLE BIT(6)
-- 
2.53.0



