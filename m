Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386489;
	b=u0kQSlKum/idwapJMnGgDJmiqTT6KuHq4indiZsBLH2IH8XGLzekaSlqQ9H21+kpSjq9
	 v/GU3tx3Er/uLlbK2ZYeC5BRsocn3sSqpIHZ4K9DI40OcwnwQ+pFGH3JGunqi8P8GMLk8
	 RSDwfWRCm39brZUZHBA7RhXFxne+qB6xdBdy/Q54lRPZOwGBUV7biLDjxHwpPnZ7uyA5e
	 jTByrSYL8rVzxXXdrNeGClpiJg2Yu4UUw7jLCFsZt+p5aTuU15Oha+mSXfwairMgrjSp9
	 o2ZRU+6KBG20pjIBjIKavm95exdujx9YWwoBbcX7fSyWh/8mO84oUq0QApuJeOl/jXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pyRog63EfOuB8TTv5709AQEjxx217sAfN4iTYEmcxoU=;
	b=spbRIfK/bguHf3QVuQoD0/PhXXWacucOwoDyK8FCUVCEGvx7pwc3TPEvf1H/1DVCJiOd
	 k+p+7jL3gczl/kxwS8oNvixQg4dx8DnMdFKMt1veo2ORaeiYclUSE8AxHM3e4GT5gMCjJ
	 cOyXZPAJPCRz6asV0QHWzimUi/FsJOt1IcsqVaK8uEPZCVsa43TvX/wZ3b1A6dsZS3Wdo
	 X8FXBXEDnq+DwqDYis4ecollDPBQx7q6s3/On08VlDIXdt9gbSFw39gIrkqrtin8YNxzt
	 Lxy7iAIYeEKQZQwF5BNEJSOdXJeToyIqCcoF/N/9hYEBSuVjybP8nW0sXRDsbURHUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RBblr62Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77215606A32C;
	Fri,  4 Dec 2026 12:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RBblr62Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E877B1F000CE;
	Fri,  4 Dec 2026 12:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386489;
	bh=pyRog63EfOuB8TTv5709AQEjxx217sAfN4iTYEmcxoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RBblr62YYDm2kfTvmGmwCqKgMxrQgZ40c8HugMd3T29zvJ9s8M1G1dgnBvKO8i654
	 JPdysc/9G0ax2N1gvhrSXFb0suxPEbLilqiqON9Ip/FY4+pGC05DFQyYuwb2JGqkV8
	 y1BAUTyrhEhCc7DcXmVhmW+DHy+4nwRDdZ1PLBGY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0944/1167] ASoC: SOF: control: reject out-of-range enum values
Date: Fri,  4 Dec 2026 19:06:11 +0900
Message-ID: <20261204100726.778940920@linuxfoundation.org>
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



