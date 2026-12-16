Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436562;
	b=L/ypiNaOQRrXccOmVTWcabIcVlbZM1vqRbjVy0S2t0i299JWnujodSwVLIT43xuyYD1N
	 pWOHfb/hgbKzAX1IMXt60Z1CTU1h7JBTjwb8plsRobM29PVbn2sEvGkoeJ6DhFA0T1GZF
	 blxwBxneu7shI3INt+5FJ3fw58CvankhE+hQddnIt+LJ3EudZSDY7FtIowoNlJ5Gt1iUx
	 SjAdd+oj1wuRpg0MS6QaazWcXgvlw2Q8ku4kupZGWorqKmZzH7mbTqDwLaVaKEYuyWBZu
	 qFoAq5C6969a3a5E2rzf3TY+SulpHUWvgfkSLh39L5/UqUWBsmQj/9fPwHlVkvlZx0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDx116wjutpVjsEqaIBTRfEHaWUHuloFFWVhwwEKuJY=;
	b=J/QCF5za1hov0DYJ1ZlyEHsULj88imSLJDd5wMgY9QyO7ifGrahfhj57BwpUPmmS6WXP
	 I7bslQQNRc73//A1+D7x0cQi1qa8IQ3NxZClhaRP3N0HaraieebrH91lmWUmhoekjv3DZ
	 BXs6RCzn3PTwE3kN0VQjZxwfHlrmxKyFHPV2kDVXRUnQ0gfmMlz+6ZLFMMaWT8VZW0R2n
	 esyc7oB/MWNpHPW7Ln+k+8Peh+ZUGVbIL8GCXUkMSryHnWLIXZsHzumYGvqCNQLYcXjts
	 jw1sO1ovVFmDPqEKs+JlYU8ppg8qhwxtGnKpWsI/B4nRzPe42gBXXwyJsKjtlTin94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OI8QJgd6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67112606A320;
	Wed, 16 Dec 2026 15:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OI8QJgd6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB951F01562;
	Wed, 16 Dec 2026 15:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436562;
	bh=fDx116wjutpVjsEqaIBTRfEHaWUHuloFFWVhwwEKuJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OI8QJgd6h54mB4Y5MXoD29uzD7t7LfhJrdjUK/yKkuqM4muqBcH+af/4N3IR3Osmm
	 rTx7niyMVgps7wK+PFLVzbhthSde91QsjbheHT/TlycUdesNtG9+zAO3anMWG20xV6
	 Qk2kiOacnXBPhFNDhsSGev+wAo/pDyHl+fa34Lhw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thorsten Blum <blum@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1099/1124] thermal: sysfs: Fix indentation in create_s32_tzp_attr()
Date: Wed, 16 Dec 2026 15:54:00 +0100
Message-ID: <20261216145410.373939310@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Thorsten Blum <blum@kernel.org>

[ Upstream commit 361da59d7909a63b978fa1cd19cde65c34c86ffd ]

Indent the show callback consistently with the store callback and use an
early return if the thermal zone parameters are not available.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261003000011.58045-3-blum@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: 52424a7805a0 ("thermal: sysfs: take the zone lock in the tzp attribute handlers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thermal/thermal_sysfs.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -287,12 +287,12 @@ sustainable_power_store(struct device *d
 	name##_show(struct device *dev, struct device_attribute *devattr, \
 		char *buf)						\
 	{								\
-	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
+		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
+									\
+		if (!tz->tzp)						\
+			return -EIO;					\
 									\
-	if (tz->tzp)							\
 		return sysfs_emit(buf, "%d\n", tz->tzp->name);		\
-	else								\
-		return -EIO;						\
 	}								\
 									\
 	static ssize_t							\


