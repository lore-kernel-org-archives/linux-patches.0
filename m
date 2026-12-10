Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915083;
	b=zREoxaYl22PBWGiwjbUO1tSO3yADb6SAr6rcyFdNF+5h2R9UbNuYdTYC638Vlnp05U+j
	 iZH0IszMeJdVgQUVjTzo5uQs0prPFEmNXkefzwn8SnjTHoekNeEkXu+6BsdV7KryYvM4I
	 Y7Cea3FqajWTqE1ZVClImLyIFFECgTPaIp3bIVA5TeW0NQXQuB/sHd78ThO81vAaWsj9q
	 U+Ec2fbUmyqlYHHtSkfpxv/OwEHPH9y11XWvi21JtVUxqTI0U+72ILGLDx+j9kqwV5NXS
	 AeUXJGCclS3cl0E/pwYjsWCeVeoP+Lj9KcNbq5g9Von42l/wn2OxGmieTFkb8syDeRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1odYVfuumYD4bdsnGj9KhTcRdXhWJuX87jh5Owq2bfA=;
	b=bUB1XeQuJnnQMyXPL1cyq+vFtTQO8V3TS6GY4ny0LyAFF6Nes94qT7NqYqed8b8eCC5H
	 SaWW0DGqbZLAP9glQSmocdbpW3UTIEhUNH80xIyWqsN1dvpGBkuGYgkrFvbDRd8ckdZy6
	 JT02ibKSVo9ymlAFoHhdBB9hs/miQ2RMmn+qGaZxiAdKQp3P/bHtrIz9s5IruS8VIsZ93
	 odYjiuPJcwQOEehaA5yaXEY8b/IeMon6Xxsd+IwKwPlhybMe7dYtkLH5rZm21DLGqBqXV
	 BQfJZRPi9R1Bf/lBT5m1AajgGEKNom97UpdaoUGleaNRsO+f0Lz8RaHenX1pi6w65OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eahT36kP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEEC606A338;
	Thu, 10 Dec 2026 15:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eahT36kP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42B061F00936;
	Thu, 10 Dec 2026 15:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915082;
	bh=1odYVfuumYD4bdsnGj9KhTcRdXhWJuX87jh5Owq2bfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eahT36kPRjWhbw6XsPf+WZ38H47o2FezhXqFaNzIj1xx9fDUak7gluZ7tpEW0D7S6
	 GANZKYYavCkiKATQt+iWMuvKn2FWhhlG2O3TDiZS8QSLDR+B4malK52Wt2XaUSv3hg
	 zPI3MS88SNsTNp9dQCW27btTGDgWIij73wuOmPHk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hans de Goede <hdegoede@redhat.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 497/592] power: supply: Use power_supply_external_power_changed() in __power_supply_changed_work()
Date: Thu, 10 Dec 2026 14:39:28 +0100
Message-ID: <20261210134044.852950824@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hans de Goede <hdegoede@redhat.com>

commit 04d9741493e7a1d17d2109f4c9ea21f3314666b4 upstream.

The power-supply core is designed so that power-supply driver callbacks
such as get_property() and external_power_changed() will not be called
until the power-supply's parent driver's probe() function has completed.

There is a race where power_supply_changed() can be called for a supplier
of a power-supply which is being probed after the device_add() in
__power_supply_register() but before the parent driver's probe() function
has completed. Hitting this race breaks the power-supply core's design
to not call power-supply driver callbacks before probe() completion.

This problem is caused by __power_supply_changed_work() calling
the external_power_changed() directly rather then going through
the power_supply_external_power_changed() helper which correcly checks
psy->use_cnt .

Switch to using power_supply_external_power_changed() to fix this race.

Signed-off-by: Hans de Goede <hdegoede@redhat.com>
Link: https://lore.kernel.org/r/20241215172133.178460-2-hdegoede@redhat.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/power_supply_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 9610ea1c341d9..0e113f40ff969 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -70,10 +70,8 @@ static int __power_supply_changed_work(struct power_supply *pst, void *data)
 {
 	struct power_supply *psy = data;
 
-	if (__power_supply_is_supplied_by(psy, pst)) {
-		if (pst->desc->external_power_changed)
-			pst->desc->external_power_changed(pst);
-	}
+	if (__power_supply_is_supplied_by(psy, pst))
+		power_supply_external_power_changed(pst);
 
 	return 0;
 }
-- 
2.53.0



