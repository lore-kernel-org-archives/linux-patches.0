Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868521;
	b=PCyCpnvU1VTCdYwmq10WGkhjTbev0CO17+0x1CjM+kJt6Zrjubefctk94jyGAZKhiNYf
	 vwusalGR18Nf6j52g/GldSvcXt/bMSv6LRMBMkOY/akbaPVqTg/Ed6p1ReP5dB64jNtwB
	 0wOtrHg7EpruN9XkS9nocMRW6MUBI+oVnZoR8g26NYe1eV3Z0jbFc7J8QBhoHIJpUURMF
	 DsRnAR43VcGxCQpo7d1ZaQdVZwrRALurTp1jzAy40tjClzCBbS6vyUAcbY4N6q8LQPByS
	 SPdQ2twal4HMreJuV3SHCkpH0/ghfQ757RipWhWAOjD825+Xvu0ucDN7g6Mu1u97pGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X44ltXVE1Cwu/u8WkuiCFxbZS9qz9IAs/UAbudEVZ6k=;
	b=YpXYsZsPbbtFggUu3+wETtDJTi838HSfLuuSVtpy5UWGnNeKeZZhawvSUF9lRilOB/wA
	 XqTQ690QKuxpW9WUD2ZhdXub7I+Mw5znpZq3dfgJ5ojlSxDxeChZL+nn+9qo5N9V90dkE
	 HTouhfbBcUnkgxo3xPzH6N/HLJ/WVjSQkjpxw8k3pd4rw6FFem8W1n2gfsr50XlIKS5Hb
	 pdBjaAZHAjX9qc0nzMHsLzBBCbKZqEd1YL+G7Xb+c77mtDLOTDLUeWgKKv2MaSkJonY1H
	 n6QzLigB7g574F8bfzbgr3fjRvb9UPeH1Kt08ztZyD5MBV0V0VlqHj2vhwIvOjU92qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxGgS6rt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8E5606A31A;
	Mon, 21 Dec 2026 15:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxGgS6rt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4431F000D9;
	Mon, 21 Dec 2026 15:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868521;
	bh=X44ltXVE1Cwu/u8WkuiCFxbZS9qz9IAs/UAbudEVZ6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jxGgS6rtgzjqZeyEphKQ/Qj1DXWDzoxBMMI2zWpVBEPH9X57GIeYaJ/Nj1Rg1W4Ur
	 v+xh6lBooSE5+3oCziIr4RJfnHHdXVWA6ro2Puv6e5eaXzA5RpYjTwtm5TenjyPi2u
	 5wd+NetQdRapjpDYGM32v8Bo13zEkbd7Le3OaxYQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bradley Morgan <include@grrlz.net>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 007/359] kprobes: use DEFINE_DEBUGFS_ATTRIBUTE for the enabled knob
Date: Mon, 21 Dec 2026 16:48:27 +0100
Message-ID: <20261221155106.174739120@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bradley Morgan <include@grrlz.net>

[ Upstream commit 0d4cbc5e83baccd73ebcb0ac975980d66347d5a8 ]

This enabled knob is a disgusting terrible hack. It has rolled its
own read/write pair since 2007, writing '1' or '0' into a three byte
buffer by hand just to print a single character, with an XXX comment
begging debugfs for write callbacks on bool files.
DEFINE_DEBUGFS_ATTRIBUTE showed up in 2016 and does exactly that, so
the disgusting terrible hack has outlived its excuse for nine years.
Kill it, and the stale comment with it.

The behavior does not change, except the write only accepts 0/1 now
instead of y/n/on/off, and nothing uses anything else.

Link: https://lore.kernel.org/all/20260818015318.24103-1-include@grrlz.net/

Signed-off-by: Bradley Morgan <include@grrlz.net>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 4fa83c0b9e5f ("kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 43 +++++++++----------------------------------
 1 file changed, 9 insertions(+), 34 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f613c148015ed..722ea604165ce 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -3354,47 +3354,22 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
-/*
- * XXX: The debugfs bool file interface doesn't allow for callbacks
- * when the bool state is switched. We can reuse that facility when
- * available
- */
-static ssize_t read_enabled_file_bool(struct file *file,
-	       char __user *user_buf, size_t count, loff_t *ppos)
+static int kprobes_enabled_set(void *data, u64 val)
 {
-	char buf[3];
+	if (val)
+		return arm_all_kprobes();
 
-	if (!kprobes_all_disarmed)
-		buf[0] = '1';
-	else
-		buf[0] = '0';
-	buf[1] = '\n';
-	buf[2] = 0x00;
-	return simple_read_from_buffer(user_buf, count, ppos, buf, 2);
+	return disarm_all_kprobes();
 }
 
-static ssize_t write_enabled_file_bool(struct file *file,
-	       const char __user *user_buf, size_t count, loff_t *ppos)
+static int kprobes_enabled_get(void *data, u64 *val)
 {
-	bool enable;
-	int ret;
-
-	ret = kstrtobool_from_user(user_buf, count, &enable);
-	if (ret)
-		return ret;
-
-	ret = enable ? arm_all_kprobes() : disarm_all_kprobes();
-	if (ret)
-		return ret;
-
-	return count;
+	*val = !kprobes_all_disarmed;
+	return 0;
 }
 
-static const struct file_operations fops_kp = {
-	.read =         read_enabled_file_bool,
-	.write =        write_enabled_file_bool,
-	.llseek =	default_llseek,
-};
+DEFINE_DEBUGFS_ATTRIBUTE(fops_kp, kprobes_enabled_get,
+			 kprobes_enabled_set, "%llu\n");
 
 static int __init debugfs_kprobe_init(void)
 {
-- 
2.53.0



