Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917086;
	b=TSkC8ZLu6sV9M7jgu4GLJjWjcW+aMj1/a+UMQCusmx4HXX3m31p+tf95V7sa3yJx69TN
	 lycxFKNwJGiE1Mwq3r50MUL41YEm5Ht12rgeTZ2cux38LN9j4USfAWOoq0QhObXp4l6yL
	 jhkD3R9JTvmB6qsnzv+2sAC+C4o2qeaXeDtxNfJWaVHuZRX6jZdFNSzf726ABknxsRl88
	 z7ZPAqK+EjN8kXwbnFn+5mPJ9qyjPHvS5ge0eFLdpjqSY3WdgFfelfXwc8L/D8bn3oY03
	 qeM8IRVqR9XXW73EkSgCFt4sCATxim1lyoC6vywCa0nV4z0kUsZ5trEfwYOJ94bzSsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917086;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vO7xcQpukOcu/EVba7EiUZ03nm387jWnnB1A8veEtzA=;
	b=TyT2j8h/LxL+PusOpyFaFccSCFf3lTFlFnOfA/Fq7wB6Cl3YooaV426s/tyjnMgma4mN
	 kDvMkRDn4Kk291Jf3Hu5eilC2EajcLv5GwQ1Y4gYKIurTTqd5wfW8bBhJIEFMwEo+DgdV
	 K55HTHuQK2c6MOxvzdRMRbR0NqD5lW+Sg7dRKVPbyARhCR5lfqo6L9mdRu3cYOJmhtgq8
	 ppIgQEH0XIMRFgjBBuqFqxZNx7clz45a6lF86hF53rHXwx6lrxWXaTbk3BeAiXgVKgYds
	 sawUAJbfLesUIEd+zMFG7DHoGLw+n3SpdEuIbpbpId5cVIe/oq3IlWtlwk/HsuIx9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GQvpRxwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE6D606A335;
	Thu, 10 Dec 2026 15:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GQvpRxwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4073C1F00A15;
	Thu, 10 Dec 2026 15:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917085;
	bh=vO7xcQpukOcu/EVba7EiUZ03nm387jWnnB1A8veEtzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GQvpRxwcAguukKG2oigYRdb4BXGpipKQ3vIjQlOjDBxJmnYE6xqdgsr/TrAZnT81Q
	 ON80rXCS4oQrd7IFr2moRNY8lwZXVelV0XY0csb7heXSGU1DVC+QYQT1+n3Zk+/jfT
	 uiYscZYnAdyj3o/PEq6Vx6ekB+I5vVqna+FJD7Uw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 067/443] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu, 10 Dec 2026 14:34:30 +0100
Message-ID: <20261210134021.700665947@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit 73d857b33cdfaf35f8d3f833b36745d91c18db13 ]

In nct6775_probe(), the nct6106, nct6116, and nct6126 chip cases leave
target_temp_mask, tolerance_mask, and speed_tolerance_limit
zero-initialized.

As a result, reading pwm*_target_temp from sysfs always returns 0,
writing to pwm*_target_temp, pwm*_temp_tolerance,
pwm*_crit_temp_tolerance, or fan*_tolerance clamps user-supplied values
to 0, and pwm_update_registers() fails to clear existing tolerance bits
in REG_FAN_MODE when updating fan control modes.

Initialize target_temp_mask to 0xff, tolerance_mask to 0x07, and
speed_tolerance_limit to 63 for NCT6106, NCT6116, and NCT6126, matching
the hardware register layout shared with NCT5525 and NCT6776+.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-76f191d0-4c79-4982-887e-e5c9a2ed7136
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: dropped the NCT6126 hunk, NCT6126D support (437b3c2a4bdc) is not in this tree ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index b7f9bceedb7b0..740f67ce1a9b2 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3530,6 +3530,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3606,6 +3609,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
-- 
2.53.0



