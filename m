Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916558;
	b=ET6PXAcQNLOqOEHJIGDSCKFoNzzZUakoMw1I0Pf0jtxDkjGfGvNQpvgyxM4xxAyRrDKK
	 18S6mSdBvmxXqpJ/rPEaqwb0ggG6NGKhR87+tWDfDhIV0f6KcXi103L+PsleXVoHsGo21
	 etGm1e+jchPIzy8ZugxVKuBVPSzM/yLmxKE3eyrKRLvMxOGDJnBZceK0cJNqLpme101Je
	 JcYJTCtO6B8Z+DaWFuY5TvD1CuxzudG9vWpdyHAYj95jiZAZ+2auH34Qg7fYWws1grpoq
	 yhrlxgWv8skCsM7OkPAV8cbCf0xjS94/zZS1yhvAliLhuQ+8qJp3OZQmzxXdxtTNccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1V/lKSx1WuFhQN2V8r17wGfUMt/fgPi23XPq5JV8Fd0=;
	b=Lbg7B7AIhNe5c7aoUzpNm+Wn/Qp29rT07MPNMRKgAV1WqghpoMURydFR4fMSJ+IAWs9w
	 J7xmMwU4NIEcMsDtKGW2dXx7K341LeQ6u2f+vj7R2I7mzsrvYXxkaffb76SxgUMoZvIYH
	 UqSNsrh/EDnOodHkXQ5RwvQNo8Xqze8WoehIx0Ceumh4/94jwMpMkKo30AJnMnF6sV2d1
	 +fAPKELyQR6g8NFq/hH80dnhBOybzRSygBgFz8j2qfKoZJJOjoeZPS9RTNLfooQoQp7fu
	 kYWIdB8fPa6k/z7d46PUWOee3AIZGTRwgFM5hE3lmuYxUgEe7PVejd7IaALmXGA0e+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfEZuMmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DA4606A31A;
	Thu, 10 Dec 2026 15:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfEZuMmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48FD91F00A06;
	Thu, 10 Dec 2026 15:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916557;
	bh=1V/lKSx1WuFhQN2V8r17wGfUMt/fgPi23XPq5JV8Fd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tfEZuMmgDmkQy51XvYNJnBJeU1D7YAXV/OUxLQalfv95JeTdT0fIW2FbinOq+Ipag
	 6wNKUKchzHCn1ELXucCqVWOfvXRbtVbCOhKNjyLCDE7/LkvVFIi5bPBDL6jBEc8fPY
	 /JfvxVBpJIq4aGEuIwXPJ/9K4Ka+ZZPmx3yXsIM4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 418/502] usb: gadget: f_tcm: Track BOT command kref
Date: Thu, 10 Dec 2026 14:39:26 +0100
Message-ID: <20261210134034.261455700@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

[ Upstream commit de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ]

Set TARGET_SCF_ACK_KREF flag and allow f_tcm to take the BOT command
reference. A usb request may be canceled, the f_tcm knows this. Let it
decides if the command should be freed. This is the same as how the UAS
interface is done.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://lore.kernel.org/r/e791c639e91b5d91a8787f5d6902e8c58f1dc172.1733876548.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/f_tcm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 96ff55f6bc2ec..190d0699a00b3 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1162,6 +1162,7 @@ static void bot_cmd_work(struct work_struct *work)
 	struct se_cmd *se_cmd;
 	struct tcm_usbg_nexus *tv_nexus;
 	struct usbg_tpg *tpg;
+	int flags = TARGET_SCF_ACK_KREF;
 	int dir;
 
 	se_cmd = &cmd->se_cmd;
@@ -1186,7 +1187,7 @@ static void bot_cmd_work(struct work_struct *work)
 
 	target_submit_cmd(se_cmd, tv_nexus->tvn_se_sess,
 			  cmd->cmd_buf, cmd->sense_iu.sense, cmd->unpacked_lun,
-			  cmd->data_len, cmd->prio_attr, dir, 0);
+			  cmd->data_len, cmd->prio_attr, dir, flags);
 	return;
 
 out:
-- 
2.53.0



