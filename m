Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444307;
	b=0+oyoGxGUpXaSfyMcbzVwuy1i1ykSjqTwQ74/SjE4raiCbJyzR/cfkPhf/tEg6lb2l0t
	 nLZD7vrh/04xHq38g4Gx1vr9aQNyyuoGh6E6qWorsZDUKOtstw1B3/S0u6Qkuq5bUXY8o
	 9kGz2z8O7QBEASW4OucZuaHEqKwmoebjIvDeIt+di9Mm2M/sXTSuosGjRyZVDXdRW60gs
	 VlVB9P5OhmPX8itcOWY8LBtOOqXKG+BXZS5sztqV+UhrI654RrLjfzf83UhV7m6mzjeLJ
	 8QMZArgV3DXSA2wt05KFa0sv6T/cRbEGhn8pYqR6G47DY6gyeYxFxhOC1OMQ3X+r+wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PtMrb3z84E/2WrHSaFtPD9+pgk6lN7xbAVd4AWFRIFU=;
	b=pDYDD7UC2Y7HkZAjGZuZNag4lfKbMtmYaEJTi2rtS+1VSJ3wmZIHxLeAW0zXxo072XQ5
	 vSeb0eLJ5wYhJ35vX1C9Mot5Wn4jnHdz6I3fpwEQQPhx7m/qMAvPsAa8u5dxYtpvmeQyW
	 Cnp1AFTAcLek7HbDU096weLqf+/ylHucR0MJMTUYer5oCPxTSjwfrQqqh0UGS2VldwC9R
	 RT0fum7IvErK4IF/lMDqa/7IDOdAo/XxX8lXJ0eRL7qHTogeY9PJTUyjy7LK/dS/bTOkI
	 wl4ofJac3rz3ghhHkskI7pEgvVUbspYOkuNBhvp2NrSvBmFbdxfsnbI8agmHnkhAdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v1M2QQT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4827E606A680;
	Wed, 16 Dec 2026 18:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v1M2QQT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992241F00936;
	Wed, 16 Dec 2026 18:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444307;
	bh=PtMrb3z84E/2WrHSaFtPD9+pgk6lN7xbAVd4AWFRIFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v1M2QQT7S6pPaw1hVR1IME2DPJ2HuZBgP6Qfs3YRZy2HOCk/ZhQT5HXiyoWBGw91v
	 OBw7wEYpo1T8UikuQE6RMmNY604UfEOUkd0w4j8As69h2Eaiz4qQC9HDNju0uejM8t
	 xddNpyrs4daJ7ZwGOH0gnZ+VVhNFLoT3gQNsfVw8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+8e498074a794999eb41c@syzkaller.appspotmail.com,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 039/540] ALSA: pcm: oss: Fix setup list UAF on proc write error
Date: Wed, 16 Dec 2026 15:44:56 +0100
Message-ID: <20261216145247.277986544@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Cássio Gabriel <cassiogabrielcontato@gmail.com>

commit 4cc54bdd54b337e77115be5b55577d1c58608eae upstream.

snd_pcm_oss_proc_write() links a newly allocated setup entry into the
OSS setup list before duplicating the task name. If the task-name
allocation fails, the error path frees the already linked entry and
leaves setup_list pointing at freed memory.

A later OSS device open can then walk the stale list entry in
snd_pcm_oss_look_for_setup() and dereference freed memory.

Allocate the task name and initialize the setup entry before publishing
the entry on setup_list. Also fetch the initial proc read iterator only
after taking setup_mutex, so all setup_list traversal follows the same
list lifetime rules.

Reported-by: syzbot+8e498074a794999eb41c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a1062b7.170a0220.35b2b7.0003.GAE@google.com
Closes: https://syzkaller.appspot.com/bug?extid=8e498074a794999eb41c
Fixes: 060d77b9c04a ("[ALSA] Fix / clean up PCM-OSS setup hooks")
Signed-off-by: Cássio Gabriel <cassiogabrielcontato@gmail.com>
Link: https://patch.msgid.link/20260522-alsa-pcm-oss-setup-uaf-v1-1-40bdcc4d17e8@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ adapted to 6.1.y: retain explicit setup_mutex lock and unlock ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/oss/pcm_oss.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 0d948e99b3354..159b111a11f13 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2983,8 +2983,10 @@ static void snd_pcm_oss_proc_read(struct snd_info_entry *entry,
 				  struct snd_info_buffer *buffer)
 {
 	struct snd_pcm_str *pstr = entry->private_data;
-	struct snd_pcm_oss_setup *setup = pstr->oss.setup_list;
+	struct snd_pcm_oss_setup *setup;
+
 	mutex_lock(&pstr->oss.setup_mutex);
+	setup = pstr->oss.setup_list;
 	while (setup) {
 		snd_iprintf(buffer, "%s %u %u%s%s%s%s%s%s\n",
 			    setup->task_name,
@@ -3072,6 +3074,14 @@ static void snd_pcm_oss_proc_write(struct snd_info_entry *entry,
 				mutex_unlock(&pstr->oss.setup_mutex);
 				return;
 			}
+			template.task_name = kstrdup(task_name, GFP_KERNEL);
+			if (!template.task_name) {
+				kfree(setup);
+				buffer->error = -ENOMEM;
+				mutex_unlock(&pstr->oss.setup_mutex);
+				return;
+			}
+			*setup = template;
 			if (pstr->oss.setup_list == NULL)
 				pstr->oss.setup_list = setup;
 			else {
@@ -3079,13 +3089,8 @@ static void snd_pcm_oss_proc_write(struct snd_info_entry *entry,
 				     setup1->next; setup1 = setup1->next);
 				setup1->next = setup;
 			}
-			template.task_name = kstrdup(task_name, GFP_KERNEL);
-			if (! template.task_name) {
-				kfree(setup);
-				buffer->error = -ENOMEM;
-				mutex_unlock(&pstr->oss.setup_mutex);
-				return;
-			}
+			mutex_unlock(&pstr->oss.setup_mutex);
+			continue;
 		}
 		*setup = template;
 		mutex_unlock(&pstr->oss.setup_mutex);
-- 
2.53.0



