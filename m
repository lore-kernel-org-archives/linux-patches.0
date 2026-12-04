Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389081;
	b=OIaE+SR5TaDw9swo5Emdnl0VdowqfIYd7d9TbfSVtH/yXxTFJjtbjuO85iPxGrGYr7ua
	 VQC8Bz+LNiMElgH3hbqTHdC4wxohgkEEqBUWeC5V9YWTLUYOkB0aLA9sFvR4ljhKBzH7q
	 AU+6wYRELMeSBojNnG/BoVq6bLb6A1eAuLoBErTWXynDktB1wY4Zk38JwDGehmVlWLbRo
	 iT0Ze8n6zEf4VlOUFmsKynUnEI+rTnyauyE11oUOuiU68ABn1MARHZJf2rpzZ577Uplab
	 xx3514CdguQvWP+vshquvs0Ii46YIWZAqSK2qGMp6pzBAciMjPzfrkUWpQDCjuSQgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iATg/sNmrVwCptfImvokYAypzaiiwRDwvvqWX7GVYaU=;
	b=F3tLuGx2RAPf6G5PR+L734N7XRDGRxtgU90v0lxbW4tsKSXZUxBoMtlbYxRNwecHwLSu
	 ptpg64G1QtWy4WkYpQuMNBgZ4c/SzyozPa+V9uVGUlqVKc323Ct4mOizEDildvwcZVSrY
	 mgFwrCbNV8LD3OVFq940jG/bT+VS4D2gqlcBzzessu2j1R3vwVakdK+ZinhDbttV6eBto
	 e3ua6r+BWa03ECEc7X3BjK5m9dUVuQMkZz6gKCxn2hz0Sugbbq6tqcBbhFSqQvBJBczq4
	 vQvd4Rhc5HWU6ToXRh/Dhgt93TxW4Rc1iYvBT94KptpWHBXZW2StJVV/I/aLWNw4E+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T6ULakc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C9B606A322;
	Fri,  4 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T6ULakc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8F61F0093B;
	Fri,  4 Dec 2026 12:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389081;
	bh=iATg/sNmrVwCptfImvokYAypzaiiwRDwvvqWX7GVYaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T6ULakc80lCsgJWwiGDBk+cSWvY1YxXRyK4SxVnKa1OtvJK0240qwCeRptbp4uqt3
	 QYeFw+mTfX3E7Q4sN7RnSdB0P1oYK1r3NF0EZ35nfvj/CpPs9r48c2XJ3XmA/VWiyE
	 zrr34NDT/GwW6q6NWKiURfwId1UesUKIqgqKYeJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0860/1059] ASoC: SOF: control: reject out-of-range enum values
Date: Fri,  4 Dec 2026 19:06:31 +0900
Message-ID: <20261204100706.300010339@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 75e13f4fd1eb8..8494f860c62dd 100644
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



