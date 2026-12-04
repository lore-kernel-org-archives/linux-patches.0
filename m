Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383533;
	b=RpMhYickpGbsLoqJ8LdbOXEqUBVXJCNyGsXlasMLDOpNxOYwcHGvCw/IgV/wq71ZhC/s
	 ToBwvHHjPB/p/KlrvpRAqGD12kZOCdA1dWmacgfaL2ofJIEmTomZRlaUFxsbZL4dgU6cE
	 RQjSflsMK550p/ppDuSZrPpDduy7mp5GQXutmhUd4ICdUOZUNE3gnRHQrW5QvCcHJocB5
	 859mC4ZItHXRrhcz/C5K+Y9Za3l1FDukIla8VboJJxm4VS979zKjl7hT5uvpfjbRZdzsm
	 Ru6naN0kQljmSbOkqusn3NJdH9eDtTqKu0SRCI6cU5ovMb39Lyqv6d7q+Ox5Q7iUbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Shxtv9eM0xLrD3DGzPIkSH/I5UOxfJkGR2kq0Vfqq+A=;
	b=PSghJdkyVxhzLgvV6uisaCyt4iFf+2nsX/OBuzUmzg/v9qxpw5+5v+cCqGwJIBzIjJps
	 AxsTlCbpRKDrN7p+NxRdcSE+VG5vyj4OljEbRTZ7Alq9ROppMzDa9m4y506cm6Tob7d5O
	 ktK6B1Nllx6e62Ox65cfRolv523o6CFnOvHU9d9iZYFTHZjYOrTW8AQOtT1kXgVbEaaqW
	 R1VQ+oywObnSf3P0ZuiJcbYNYzOjdaOj1MVQaKv7GqKBpZYrlb8cCu20CV9rIPT0X93RP
	 AXr7wGZpVL66Kwgx6GcB1lfaB9f1iScQpjMo1BtGvmZ3EHR7jkuBRc3+q1LAwd3DQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wbetHO/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197B4606A322;
	Fri,  4 Dec 2026 11:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wbetHO/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F161F000CE;
	Fri,  4 Dec 2026 11:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383532;
	bh=Shxtv9eM0xLrD3DGzPIkSH/I5UOxfJkGR2kq0Vfqq+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wbetHO/LHXgonfTVHE3YpgFgfT2JUHI6tHSTmmMCfat5bV8Pm9hYsWZgy6S9yfsb9
	 1awNA4MXCIEAfPLNTghXAe70JIXS/Gmx928JmaQvpbn/keeZcg7gd8FXtiLk/XLIgn
	 rS2eA84QPrZF5tczg+hmHyiixfyyCjIBh/GASIAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 261/555] ASoC: SOF: control: reject out-of-range enum values
Date: Fri,  4 Dec 2026 19:05:04 +0900
Message-ID: <20261204100619.054045215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Arnav Kapoor <kapoorarnav43@gmail.com>

[ Upstream commit 3092b9e481fedc413bf7acda9edc04b0bd8cb28a ]

snd_sof_enum_put() passes the item indexes from user space to the IPC
enum_put() op unchecked, and the IPC3 and IPC4 ops store them as they
are and send them to the DSP. With the IPC4 sof-hda-generic-2ch.tplg on
a Tiger Lake laptop, "Dmic0 Capture TDFB angle set enum" has 13 items
but accepts 13 and 0xffffffff, and reads them back. The ALSA mixer-test
selftest reports this as a write_invalid failure.

Reject indexes past the last item, as snd_soc_put_enum_double() does.

Fixes: c3078f539704 ("ASoC: SOF: Add Sound Open Firmware KControl support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Link: https://patch.msgid.link/20261118103129.113970-1-kapoorarnav43@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/sof/control.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/sof/control.c b/sound/soc/sof/control.c
index 463d418e72001..0800e9ffd7256 100644
--- a/sound/soc/sof/control.c
+++ b/sound/soc/sof/control.c
@@ -120,6 +120,11 @@ int snd_sof_enum_put(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *scomp = scontrol->scomp;
 	struct snd_sof_dev *sdev = snd_soc_component_get_drvdata(scomp);
 	const struct sof_ipc_tplg_ops *tplg_ops = sof_ipc_get_ops(sdev, tplg);
+	unsigned int i;
+
+	for (i = 0; i < scontrol->num_channels; i++)
+		if (ucontrol->value.enumerated.item[i] >= se->items)
+			return -EINVAL;
 
 	if (tplg_ops && tplg_ops->control && tplg_ops->control->enum_put)
 		return tplg_ops->control->enum_put(scontrol, ucontrol);
-- 
2.53.0



