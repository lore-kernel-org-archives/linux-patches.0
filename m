Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915077;
	b=wzo0d+miilu2Ev+7Dft57/d2j+JQVzVDLnywxJhKDqRqnRqI2loyzI18dlKGldesbwVf
	 aMRndo73z12GMTgWnQTA88CIJigqnySJ6OxcnyK4gJsWWgUnrv8vlhkBYFcYpzjYJqKrM
	 sNqW7o7fzug3kp6vCz4Iu/k7psw1E6RdvHDcsTwzhmUS8nT3zZy5SYz0hLXhs+5ns5CYk
	 rxfxUE2dxHSqdnIFz+d+yLaz8qRGiBxIEI7YUgusoSEZ2AK9eZ5hqNz8k9jfJh7uKnmUs
	 nsM2TQRYd7rLJ81N1EqS/icHQwavXsNbmK+NTI/yWRxdIN2yngwZay0cIoYTqYI9BBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gNzGcmhWnIYCRaoebQ5/hr/ISI5sqJ6kPwTFl4pCmk=;
	b=M48TZeThsIaFHoMFSdOI6hxw9wYP+gmb//xYaAskfRcXa4bh+OFZEa+vnDoQd+/JdCZf
	 G+EB4f75DoRoRYPfIgF4VEaIm7WRARd33ONXL3fYUrjlq0mE0I6hrmdVuR9IhTA+aT6ji
	 ZnrnAvIVNuoNxKbLcVvL3AonGkaUe8fOJqqarzw4KJDYVfQCo3cuCRl0LQeaeGBjfDrEj
	 h/5gcLorM3cDWrCJSCHG6c2EPb+eLGfRvYH076Er6fKDhkQZ/Mom4H8yni2XEz+i4eH8w
	 9NHmOmc0l9rL+M53ZNHZAOjh7tPNz7cQpnj6QNsOx57TqrXJvr28O7DkSyKNmj3lVHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jyp4N5t1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DE7606A31A;
	Thu, 10 Dec 2026 15:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jyp4N5t1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEDDB1F0092B;
	Thu, 10 Dec 2026 15:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915077;
	bh=5gNzGcmhWnIYCRaoebQ5/hr/ISI5sqJ6kPwTFl4pCmk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jyp4N5t1dgNndFFv+7W6DzFMbOavFcZyR3GW77qw6cihr9GEBNZw2qMSNuE3MQrPi
	 UAQ0SrpTlL24YHNSqW5Sy7ulWGbbljsON6ssQUhEWIJkJoFMy7IzI91sqMuWOgiHVW
	 Vmzj7WtAQ4mSy9iN/e/x5N89okGtUruTJn5SP5Vs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 495/592] usb: gadget: f_tcm: Track BOT command kref
Date: Thu, 10 Dec 2026 14:39:26 +0100
Message-ID: <20261210134044.803746439@linuxfoundation.org>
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
index 87860f6bbc043..3ab985a29f843 100644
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



