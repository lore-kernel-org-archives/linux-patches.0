Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444819;
	b=nB3Wvstdn2mtlIRRJqQ+HXeWS4EM9qtlxC5ol4aIAtJKhhdUeSUVCg4LDiwfwFoEvFOR
	 klM2LExdYdlnLZcgp6BAiET9bgBiaFa6G+gmNHu2qUV6ZYaPgk7DM/H8dGrP0WY5XvxWC
	 D/1/KIknEOEjpUvkBOjixTbomkiOjKxbuCgJCTHyoaZ9w/FKN7OJoEAQmZPfvfj3TifRf
	 ihhytT8t7URxxzMP01UgKCAj2/A9Q1VfCPDewUQhT/sc143YSwm4N0YEbBEVuSRlJB2Ep
	 hRz08IgQFl9mXT3zqv7WZepMhKMK8NsFGtbSBZxuWh7o1PyaXDBS6ifGHJWeAVnWtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sl7JPyC0Tn/qg8xfP2fD/6uhBmPsED1XT9Cemqn2Ksk=;
	b=2zFbLz7oGy0BoEMJWVKyLXlETn2b7xnq13EeEreevzoe2i7qVqkuD5ayBHdb7TVIBOpa
	 3s86jVjGdPrEvF//vRIz3FRO8WX/Fik1RF8h6n5UDeVpGloVbIN4EDoSFZ12JnBNt14sN
	 O8mFvLV1f4CKx68CfFc1NG79RMPSC4nOoFVbxCeNmVXwRujpuiXdaddnalrfiifOlGyUp
	 CrSSeOjUh0vntP4n6oLVVXveaKdZ8HqtLXN1qmqMeJHOANFmlJobD0iqgXIksbRhiePj8
	 QMIEbNSQhICxcXWKtXEuY/LGuW1qLyR3ru8TdXr36vtcm/rNTJaKF7RdVh+7IMYyeZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bbyg+AX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B61606A331;
	Wed, 16 Dec 2026 18:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bbyg+AX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB621F00936;
	Wed, 16 Dec 2026 18:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444819;
	bh=Sl7JPyC0Tn/qg8xfP2fD/6uhBmPsED1XT9Cemqn2Ksk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bbyg+AX0ZwRtHMTOjeNx90ypxKjvn5g0EL1MU+0D/Jy+cOmFLKoBN5AukSPg6h7DV
	 7LSZmNAnSAooaGOWGahZC+wMjCOhWhuYsYZGryXr+e/VRbUIYwqK4MQpItpH78l6Sp
	 akHg8trsLHB8IzknNV+sCa7pdaPFOJ9MxNY3a/Bs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Walle <michael@walle.cc>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 205/540] regmap: add regmap_might_sleep()
Date: Wed, 16 Dec 2026 15:47:42 +0100
Message-ID: <20261216145251.858857141@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Michael Walle <michael@walle.cc>

[ Upstream commit a6d99022e56e8c1ddc4c75895ed9e3ce5da88453 ]

With the dawn of MMIO gpio-regmap users, it is desirable to let
gpio-regmap ask the regmap if it might sleep during an access so
it can pass that information to gpiochip. Add a new regmap_might_sleep()
to query the regmap.

Signed-off-by: Michael Walle <michael@walle.cc>
Link: https://lore.kernel.org/r/20221121150843.1562603-1-michael@walle.cc
Signed-off-by: Mark Brown <broonie@kernel.org>
Stable-dep-of: 5cf0969621bc ("pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/base/regmap/regmap.c | 13 +++++++++++++
 include/linux/regmap.h       |  7 +++++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 6d8ed7683a387..1b428a3e5166d 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -3532,6 +3532,19 @@ int regmap_get_reg_stride(struct regmap *map)
 }
 EXPORT_SYMBOL_GPL(regmap_get_reg_stride);
 
+/**
+ * regmap_might_sleep() - Returns whether a regmap access might sleep.
+ *
+ * @map: Register map to operate on.
+ *
+ * Returns true if an access to the register might sleep, else false.
+ */
+bool regmap_might_sleep(struct regmap *map)
+{
+	return map->can_sleep;
+}
+EXPORT_SYMBOL_GPL(regmap_might_sleep);
+
 int regmap_parse_val(struct regmap *map, const void *buf,
 			unsigned int *val)
 {
diff --git a/include/linux/regmap.h b/include/linux/regmap.h
index ca3434dca3a06..3faf5d5dbb26d 100644
--- a/include/linux/regmap.h
+++ b/include/linux/regmap.h
@@ -1219,6 +1219,7 @@ static inline int regmap_write_bits(struct regmap *map, unsigned int reg,
 int regmap_get_val_bytes(struct regmap *map);
 int regmap_get_max_register(struct regmap *map);
 int regmap_get_reg_stride(struct regmap *map);
+bool regmap_might_sleep(struct regmap *map);
 int regmap_async_complete(struct regmap *map);
 bool regmap_can_raw_write(struct regmap *map);
 size_t regmap_get_raw_read_max(struct regmap *map);
@@ -1905,6 +1906,12 @@ static inline int regmap_get_reg_stride(struct regmap *map)
 	return -EINVAL;
 }
 
+static inline bool regmap_might_sleep(struct regmap *map)
+{
+	WARN_ONCE(1, "regmap API is disabled");
+	return true;
+}
+
 static inline int regcache_sync(struct regmap *map)
 {
 	WARN_ONCE(1, "regmap API is disabled");
-- 
2.53.0



