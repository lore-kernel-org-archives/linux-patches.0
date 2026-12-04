Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386631;
	b=xkrK5Q4ArmM8mHA9NHtfNosvpfqR/F1wulA8MZEobzFsjKbwPVqX4tc3NFkIsY6nmDIK
	 Nfnq77h6aki6Jg2dpBfB4hL5dYJxZtdkVy1jANR63/Qj2zZN0i9hsjQN9abuq/IaBIY1l
	 z3noFDkuaRuFSdf48fopk2yk987T8e/RYi8a6co+0n47A5NLiuE+nttZ9r9PEv29R/Av2
	 qDYYcsoRfdLPsKsnkzq11Pv06trwY6LKX+uAJGdw6eRXe7dlM7YfHBuBhACAOIM3HO8fD
	 KPQngZgJGA1GmYp09cQam0h6lpxx/39VAR0THgWIaxGULKgN+9Pec2t+G18MWGwclgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jbRp+qqD3+th2CG5JPosVRp99T/vdxix9cYiHETVHRw=;
	b=GoxS35jO7k96AYjYSue27Vxf73vi+5rYfGcTIkhg+Y3CoqWUhGY4ZYOHydftO4FHXTd5
	 V7qvW6vWK2Z/Di0K658kSzH+77jLuSanjY7KGqt2/9MHEx5CP6yGmcJOyvrj16Mkb8ziM
	 XymkahNfm9639foXhQjgyj5SiKrF1z5xz568WYlwLL0EzKYreH9kOaE591+M7dPW2tSCV
	 tL5BZlObHIzC3wdml2wCS9Q9ybol521SaV8WKzJnjmG7HqWwDN6KSeQatGl82DtAOE63N
	 Rdl8e5rYVLRTY5ti8wVSTuyDMir9shfnxS66ZeHaU2qgg3GkgUdIj7vf5XGcZXVQkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdlLjBB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23D7606A32D;
	Fri,  4 Dec 2026 12:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdlLjBB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5711F000C2;
	Fri,  4 Dec 2026 12:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386631;
	bh=jbRp+qqD3+th2CG5JPosVRp99T/vdxix9cYiHETVHRw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zdlLjBB8Mx63ecJpfg2fHObYFZjp4OUO7SZfiS7fOvcs1+niMc9OWf5mblAmVXvV5
	 B6as/bq6K1JheiDdn29SmctaBR2lijlaDUnpAHAOOKEyk4prx+glrGKG0aJZxWydHR
	 xLJ1+TnKRsl0Q0Bjex69oNflheBUgAKBTLsWVNeo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1046/1167] hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
Date: Fri,  4 Dec 2026 19:07:53 +0900
Message-ID: <20261204100729.445706738@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Guenter Roeck <linux@roeck-us.net>

commit 39cd14ca605d1aa55a0ad26767014a88b5c39f20 upstream.

On NCT6775, bits 0..3 of REG_FAN_MODE hold the temperature or fan speed
tolerance (tolerance_mask is 0x0f), whereas on NCT5525, NCT6106,
NCT6116, NCT6126, and NCT6776+, only bits 0..2 hold the temperature
tolerance or low 3 bits of speed tolerance (tolerance_mask is 0x07).
However, nct6775_update_pwm() masks fanmodecfg with a hardcoded 0x0f.

When bit 3 of REG_FAN_MODE is set on chips where tolerance_mask is 0x07,
nct6775_update_pwm() includes bit 3 in temp_tolerance[0] and
target_speed_tolerance, corrupting reported tolerance values and causing
pwm_update_registers() to OR bit 3 back into REG_FAN_MODE.

Mask fanmodecfg with data->tolerance_mask instead of 0x0f in
nct6775_update_pwm().

Fixes: cdcaeceb74ff ("hwmon: (nct6775) Add support for automatic fan control")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1418,10 +1418,10 @@ static int nct6775_update_pwm(struct dev
 
 		if (!data->temp_tolerance[0][i] ||
 		    data->pwm_enable[i] != speed_cruise)
-			data->temp_tolerance[0][i] = fanmodecfg & 0x0f;
+			data->temp_tolerance[0][i] = fanmodecfg & data->tolerance_mask;
 		if (!data->target_speed_tolerance[i] ||
 		    data->pwm_enable[i] == speed_cruise) {
-			u8 t = fanmodecfg & 0x0f;
+			u8 t = fanmodecfg & data->tolerance_mask;
 
 			if (data->REG_TOLERANCE_H) {
 				err = nct6775_read_value(data, data->REG_TOLERANCE_H[i], &reg);


