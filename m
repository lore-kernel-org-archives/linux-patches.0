Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917858;
	b=fzz6fg8keldkXyjLbawzNSlCgryuwxZlKddlteviMa1Ko8cjiurFYK2jznc4hF2eluwI
	 dwGiDR/asctC2GyV2pO0ZMuX9BkJZLzPR5qWQy35hnYWuW5XlHvNUwh98Iracdq96xG46
	 Dy4bydQtck8Gd3TopcBauNFTcvO6rNigEKI/1iPyUreR+9FrXPwz1bQVKp/c0j74MvC51
	 pePDkiSckIQeftTNgKmiI+k7rDvWPpd6bhWlY/vgenYLkKUQIUTn8Q3i6Hs8+IVyyvSb8
	 tUIqKIkbkEVTGGp/b+GXkt/py7uLu1+qjdHxVZ2AGwQ0QDaZ0yGtE3IpNQZ7uTbLiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JGszYok/1Gz7sLC99MZK3GeNshwsrxGYNS6PSL0JW1s=;
	b=4ZndCovx7wo/Y2brynzuqJS7thXrsE+OTYfgsF9EOdy5Mf7j3s6c/hJa6g8ZkwFVwdt4
	 7ETOkF4BFPIq6wW92R/30GGIE0BLM03ex0rIuQNp9vuwvGTCol43/TmqkIrCGaTLn6DfL
	 RVrVX6opff/ayHGY/pXp3FazCZphwuo0B5DTraYT9RYZHlK6bM6AVeu4UthbxampWA4q6
	 9ZxBhKdqMinPHUHIEkplI6lXpiMwD25/ga95xmOxqcNhiix897u3YQA9lwTozpYIcSULg
	 OpNEyzv+z8Gzo2ZCwvSRsBIPoscRAwsDhwdxC+TfbZU8oNFnOP/0Vx2+dI6tgxzevNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kqcjH1E2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68AE606A31A;
	Thu, 10 Dec 2026 15:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kqcjH1E2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029941F0092B;
	Thu, 10 Dec 2026 15:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917858;
	bh=JGszYok/1Gz7sLC99MZK3GeNshwsrxGYNS6PSL0JW1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqcjH1E2oDlMvmch9GxiZITzxdxU24KLJ13oqWoeHD+FtWemq93Rxi2F3AwNtACNq
	 vK3X7Dfd3gbFWeNxgbsP+w9RMIXhexcIdhtAo7gm5EnYWQALgaCmFIHhF2yBYowe1w
	 GcMMNtUfhZ7j0fsoy46jkc2ljcIeQyOt5bb2izCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 379/443] usb: gadget: f_tcm: Track BOT command kref
Date: Thu, 10 Dec 2026 14:39:42 +0100
Message-ID: <20261210134030.165369962@linuxfoundation.org>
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
index 26ad1651c677d..c4520064877be 100644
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



