Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911738;
	b=NvCikszB3oIUbIc0gIEDonIN2PhZGe3Ug/d+XPlMcvRPhaMN/fvz3u+9gF4xV3YQYsqQ
	 aVVpAKyX3A6n4FAj/YwJgqBdKFpRTByPBRTSkBj9TQVN7KA37xFmuHhSR19ohhy5m6Dee
	 3XoZNhsN+lZ1bqqFnx3A512RPVLjSL+kkXJ7p+zW+iEP/yMlt5YAoswM0htnbY3pmpxLp
	 ZJtrnh2IrRI+peISgLHN0lyzBkBjnI+bHVSsHkvM9HIEpcHfp5Fdw8toVT3tBVaiEAtjw
	 YycgpQLVwvfN0+TVvt5NCerqxcz9E8dt6gdg+x1uRXz87QrtM7Ss9QafXRBUYfAxckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V70NApXzpR5gi0n1RGMwnyTT4zX0oGQgWDek9Up1L2I=;
	b=L6FECzjXdrcU3aOqCHghBKu1vhHwoMPjMal6HWGN1X+dEUTg66CIP1iHVbD1ccWI1cQ2
	 1u11gdM/zhFnx7fFnlY4H2ASjQTJMcattRlGRvukclUNP3zRGljIBGUuTQqbKIygP6Qwi
	 JuU1Z6HIPoxuV9fUoz5NuAo2EVpC5snr5hgS6jbkKN0mhYAEiiH5MdttG7dFpN+QGnv2p
	 fOv052TNip+xvz/gMPP02gs9edVI92PJZK45x/njP9mRoxt+u5K50/p6EgBeaVMsudU3F
	 KzMVMfyi9ssFSt4twZZOwe9qMWeLaRTMh+STCsg6iJYv2+hThQ+5Ldm/Hiko0O8K/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gUsYyE8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C084F606A32F;
	Thu, 10 Dec 2026 14:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gUsYyE8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767C91F00A04;
	Thu, 10 Dec 2026 14:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911738;
	bh=V70NApXzpR5gi0n1RGMwnyTT4zX0oGQgWDek9Up1L2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gUsYyE8hmQunrjmYKJHqPKgh/K2dQy8+nFwwGMrMbiLsRX6aAwTYDQbRy8m9IKP/G
	 TbSYnHHkmCWnbqbRoZypFAFhBZbzrVtvsazRT1OjHm8F2ETTpp+8R7763+XhSYYLr2
	 ZS+/QxKVBYtdRFF2jHjSUuiGfj6QeRN4w3fy/8TU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 058/588] ALSA: pcm: oss: Refine slave hw_params after setting format
Date: Thu, 10 Dec 2026 14:32:10 +0100
Message-ID: <20261210134033.527447806@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

[ Upstream commit ddea524e437eae0d5581482a90565b4c1e6d4b24 ]

Commit 93d7d38fa61d ("ALSA: aloop: add DSD formats") added DSD_U8 to
the formats of snd-aloop. Before that, its narrowest format had 16 bits.

However, snd_pcm_oss_change_params_locked() sets the slave format with
_snd_pcm_hw_param_set(), which does not refine the parameters, while
the access, rate and channels before it are set with refining helpers.
snd_pcm_oss_period_size() then reads a buffer size maximum that is
still computed for the narrowest format, now DSD_U8, so the OSS period
doubles. With the default U8 client format, the doubled period no
longer fits in the format plugin, and snd_pcm_plugin_alloc() returns
-ENOMEM. As of now, an OSS program that asks snd-aloop for 8 channels
at 192 kHz gets ENOMEM from SNDCTL_DSP_SPEED and from every later
ioctl on the same file.

The issue can be reproduced with this program, where card 1 is
snd-aloop:

    #include <fcntl.h>
    #include <stdio.h>
    #include <sys/ioctl.h>
    #include <sys/soundcard.h>

    int main(void)
    {
            int fd = open("/dev/dsp1", O_WRONLY | O_NONBLOCK);
            int ch = 8, rate = 192000, blk = 0;

            ioctl(fd, SNDCTL_DSP_CHANNELS, &ch);
            if (ioctl(fd, SNDCTL_DSP_SPEED, &rate) < 0)
                    perror("SNDCTL_DSP_SPEED");
            if (ioctl(fd, SNDCTL_DSP_GETBLKSIZE, &blk) < 0)
                    perror("SNDCTL_DSP_GETBLKSIZE");
            printf("block size %d\n", blk);
            return 0;
    }

Before that commit, it prints "block size 65536". After that commit,
the result is:

    SNDCTL_DSP_SPEED: Cannot allocate memory
    SNDCTL_DSP_GETBLKSIZE: Cannot allocate memory
    block size 0

This patch will set the format with snd_pcm_hw_param_set(), which
refines the parameters, as is done for the channels just before.

Fixes: 93d7d38fa61d ("ALSA: aloop: add DSD formats")
Cc: <stable@vger.kernel.org>
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261125181005.3683575-1-hengyul@cs.unc.edu
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ sashal: kept the (__force int) cast on sformat, since 01edf81ac857 ("ALSA: oss: Drop __force casts") is not in this tree ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/oss/pcm_oss.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 108ce92b62ae1..da11ec7629833 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -919,7 +919,8 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 		goto failure;
 	}
  format_found:
-	err = _snd_pcm_hw_param_set(sparams, SNDRV_PCM_HW_PARAM_FORMAT, (__force int)sformat, 0);
+	err = snd_pcm_hw_param_set(substream, sparams,
+				   SNDRV_PCM_HW_PARAM_FORMAT, (__force int)sformat, 0);
 	if (err < 0)
 		goto failure;
 
-- 
2.53.0



