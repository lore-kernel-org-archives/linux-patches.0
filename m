Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914023;
	b=ldViYJ83NkI59E8OZ8+ao5bItATca5XLFWNuq5JOwQ2gbVxzQ3SSDWdYyuON8jZ8Yli7
	 bYcWmMfJNwP6SE+XJ5w41Zpc8bMzb9eBK9D6Q2leN1GFMc32poN+iTCBwWuoGFJSGEZ81
	 52nGL6/TEz0epZpma4sOTK2LIVEbvNxnGdSwXXUIaXwLuI0vL1RrOigW2cwPkmAd2A3oz
	 vZJaAqEmOhWZK2sB1/ugFJ/n/t3MLmNwM7f3wl1Od7DLdkragqVuEUJ8J4zcq2Li7GRFP
	 /JnHiS8/1OBOgTvU+k1kF+pwHmHzM+yqfdp77x5TVSQVoAAN0hHFY5YHDnHnXWsgd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PjrPNrTqvCP2jIScLLDdAIm0I/ypUtAV9JSBALkBw10=;
	b=Ye2UmB1SDKP5rquJvyJbo+5TUHixhUGzMFSmZ9u3jvj/0Ew8F5LApRDwvtnmIDd8cQ4O
	 RkhcK2tx9ASK3nHEZHVvLus4qNw5X5/qtu4HM7sIxewYWTcGfX1PeHFRk8DYllD0GOpG3
	 9QezC2xBXCvrryi+Thc/GKBo4B0I7oKQiWZ9/ZZY1Z9qywx45PKDnxAHm0MZe0DDdoYoY
	 4wWCM2uRJvBXdtZzcocYNsztiE+LJGtdiSUeTuWfyadQaaD1rYb1wfBgn+EfvAqzkHEqp
	 H24YtQfwlfPQXhk9dwzMUK9cI46r/3SXMs7z+BBhfWtfiJ+AUol/UbBeN/U/T/avJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oa3RlxYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE328606A685;
	Thu, 10 Dec 2026 14:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oa3RlxYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496DE1F00A04;
	Thu, 10 Dec 2026 14:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914023;
	bh=PjrPNrTqvCP2jIScLLDdAIm0I/ypUtAV9JSBALkBw10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oa3RlxYzPSTkHOkMolDMWtw0Kuem0Q51ycnzjnWUFowoyQjfBS76/F9zS4H5Jxdij
	 mf8ZOeO3EKq91Qrj//JXOGRn7y7yi48O2xFV4PndkKTK25hOl2k+ILh5DvnAtQuUrX
	 4eDhpwOipyUAk3R/mKQG0r5yIcjfBUhl8mkIYZv4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 120/592] ALSA: pcm: oss: Refine slave hw_params after setting format
Date: Thu, 10 Dec 2026 14:33:11 +0100
Message-ID: <20261210134035.470068458@linuxfoundation.org>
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
index 381df3bda3c90..d5504a860b470 100644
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



