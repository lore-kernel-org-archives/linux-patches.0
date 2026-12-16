Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436467;
	b=XfaTTRwVtfLHM8kHZn89anBBEnkTXOlMFaxKu01TgXQtcwn3MQdnJ/jPRAzOxeW+99Dx
	 kxGIQNYywzNVRSvnoCJBux8WEhW/yKJ8x8PrkD6rhHcQ4SRtGzOjzfdlVnuxlmJEYOn99
	 QknwJGehM3m33RrAv5QYTrpGY3mUZQtR01OSR90oHggpodrKpHRLnoyRmTBV5/VLpjPSH
	 xRkDuaeURF3kGMjXuSjT0sPIN5ITmdX59ifl1JVwBbLXEdQ/EUzHSHNylgpKrZ73m7FBG
	 QmYMV/3k3ayZpNhOnpzJtoyk8gv1tkDc4bHdPsBHswQHJhqmnRRlrj2gG57xYVzQjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GTZmMwHQh8U4gDQIAuGeke72SWdj/5ySW3iSw9U4ENw=;
	b=rznx13OnUoicBQ9iIFYeidK6Jbrw6/mDO+okEy7l1vMlmU7MaZFhEoeMvztVUJaDA8cO
	 xlGTDs+0PHEoC6BHRreekw50dYnrvI05ATKB/s9U5FsleAR0b01Fud97hmihUURH1WCQX
	 X3KMmLuaH21tiDyXDjxlsDHpHj1JaADL7hmdB3ea8Uz6Ur1RgPZf6PhNzTOTxzFecAUvi
	 IpPyGmJZm+g/w7Eh9or5GnV0Md4XJ/EzY7N0uWZq/zdqsekxHSp2HtReegTBzfeViIaVQ
	 6qMwa/XCmm/NYFzf+ALFHxOqcU31rlGY7Qb6Ryo181LMfQ3DnSn7826xoSAQeR5RoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fkiSrl/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B693606A33B;
	Wed, 16 Dec 2026 15:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fkiSrl/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05BE1F01562;
	Wed, 16 Dec 2026 15:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436467;
	bh=GTZmMwHQh8U4gDQIAuGeke72SWdj/5ySW3iSw9U4ENw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fkiSrl/C5zOtQLDJyabqEDYHTAOpgjaLGTR7tSHO9cGW/5ZrXOZ662i+mSPMh+sFj
	 T49nrTOp78H1vQjNt7VMFgo0OyZ4PnYgchLIbTFtD/dmUPv/bwq8oLQbqzZLyjYB6P
	 PHP0xhF41W/ZCwbSzUpCQmJHG/OjU8P5/tPDOOk4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 7.3 1028/1124] ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
Date: Wed, 16 Dec 2026 15:52:49 +0100
Message-ID: <20261216145408.504328380@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: koraynilay <koray.fra@gmail.com>

commit 953e4f5a168238731a1ccf7c7631c83e19dbd7fd upstream.

ksmbd_vfs_fill_dentry_attrs() queries vfs_getattr() with STATX_BTIME,
but discards ksmbd_kstat->kstat->btime and unconditionally initializes
ksmbd_kstat->create_time to ksmbd_kstat->kstat->ctime.

Check ksmbd_kstat->kstat->result_mask for STATX_BTIME and set
ksmbd_kstat->create_time to ksmbd_kstat->kstat->btime, only falling back
to ctime if btime isn't returned, matching the existing behavior in
smb2_open().

Fixes: 5614c8c487f6 ("ksmbd: replace generic_fillattr with vfs_getattr")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.3
Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/server/vfs.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1913,7 +1913,10 @@ int ksmbd_vfs_fill_dentry_attrs(struct k
 	if (rc)
 		return rc;
 
-	time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
+	if (ksmbd_kstat->kstat->result_mask & STATX_BTIME)
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->btime);
+	else
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
 	ksmbd_kstat->create_time = time;
 
 	/*


