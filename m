Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386325;
	b=3ALyRWTVYg3ZUMwv1IIgAJzqDopTALyNI7WXTgB6ktcJDr0RwMQsDCigZkjO2GQs+TEa
	 OpRQt16kevOnCYkvIZdF0KYmSRvfmK9oyH33O+kT/7+vAa3mcA6y4aHWwH0aUMdtUWTxs
	 mdvEHyJyH66+3vSumjeLQMxm7i5L/tEwaflP/PIHhvSCYgNxdhQ6UgN1TUd+sOXU1YhjE
	 ApNAQNgpxqPa2hPlEOnwWLTuW0S5RhZka7vSiUjkrDleZldXFN3Bf/QG9xZYB45UB6rmR
	 Z9kWJnxMoz3U6AmsgMsHKcezAapfoEPEICHaiq77gmvtuvBGHYq+NW7/27YZFbHcTDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=81FkvtgBruy/cDgvgXQDLPOW2iwCsihJuZ4X402cHbg=;
	b=Rp+8zZsyc4K2+LrjNhPHbKJqU7x8NnHi1zvZsS6O4oovAMb/2xFNBHqpJ5RZ6/5E7LQ3
	 1BrvMhFMJ99zHeAZVFZ97VeA8H4fBaT21HzPgHyphrJNVyisfgBm1daHSkjqoExH0lDde
	 JIFGnYfpMySPAGJxSzBWDeiKSNYBauDayGjHM1ckbgKIown7pZZpkZ7YOurs3xHVuqg0w
	 gTaGpWZEtN8aVNuCJ42/NdL6UZBAGdGKWog8vpyoMou7FdF7DOSG0XbWZFQI5GgKC8xxS
	 5nrNFET6zRUtq3bjoT5naBxiqeM6clNopAb1jKl+4gmRBY16oqKRoDn17TInTDYXqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OnqvIeRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E5E606A334;
	Fri,  4 Dec 2026 12:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OnqvIeRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F161F000C2;
	Fri,  4 Dec 2026 12:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386325;
	bh=81FkvtgBruy/cDgvgXQDLPOW2iwCsihJuZ4X402cHbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OnqvIeRqspQrImTX8rbvh3K7/zeW21e5+mhGy8cRCUSkAFr02An3h8x9k+6bs27Ub
	 aNmjgW8RgxGTYdnAAWKKUk8tQncpcOejNzsko2b8doh/pvpcLeeZ5ezgMLAZY37JGs
	 5+eoNmtcTVv9rbWX3S5MmOGHNPAexUxoI9sbZ/fw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0916/1167] ALSA: pcm: Use CLASS() for fdget()/fdput()
Date: Fri,  4 Dec 2026 19:05:43 +0900
Message-ID: <20261204100726.056182354@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit d90950c6a2658ed8cffb4255a5ddba9c831389fe ]

Now we have a nice definition of CLASS(fd) that can be applied as a
clean up for the fdget/fdput pairs in snd_pcm_link().

No functional changes, only code refactoring.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://lore.kernel.org/r/20240223084241.3361-2-tiwai@suse.de
Stable-dep-of: bedefcbb8a08 ("ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/pcm_native.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 2921ba9f72d41..d7145382ea1a3 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2295,28 +2295,22 @@ static int snd_pcm_link(struct snd_pcm_substream *substream, int fd)
 	struct snd_pcm_group *group __free(kfree) = NULL;
 	struct snd_pcm_group *target_group;
 	bool nonatomic = substream->pcm->nonatomic;
-	struct fd f = fdget(fd);
+	CLASS(fd, f)(fd);
 
 	if (!f.file)
 		return -EBADFD;
-	if (!is_pcm_file(f.file)) {
-		res = -EBADFD;
-		goto _badf;
-	}
+	if (!is_pcm_file(f.file))
+		return -EBADFD;
 
 	pcm_file = f.file->private_data;
 	substream1 = pcm_file->substream;
 
-	if (substream == substream1) {
-		res = -EINVAL;
-		goto _badf;
-	}
+	if (substream == substream1)
+		return -EINVAL;
 
 	group = kzalloc(sizeof(*group), GFP_KERNEL);
-	if (!group) {
-		res = -ENOMEM;
-		goto _badf;
-	}
+	if (!group)
+		return -ENOMEM;
 
 	snd_pcm_group_init(group);
 
@@ -2348,8 +2342,6 @@ static int snd_pcm_link(struct snd_pcm_substream *substream, int fd)
 	snd_pcm_group_unlock_irq(target_group, nonatomic);
  _end:
 	up_write(&snd_pcm_link_rwsem);
- _badf:
-	fdput(f);
 	return res;
 }
 
-- 
2.53.0



