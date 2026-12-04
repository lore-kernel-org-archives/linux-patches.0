Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388758;
	b=3bRsSBI9ruDlxM6e1H8uIhyehIpCYAXotwQ15pf0oWlFNxrcOdWgsgENp/vAQJQxLMk8
	 h2KROxZdYSFWGd5n773W70ovc6B6HO/LQXtet7LfeaSY2AdEtZ0Qr9KmdDDQIA6wlNfSd
	 zaKvHCCxBGRG21Gv+vxrbioUxim/jBJxgXX+yzLjgKvx81+VXAM9tmEnAIlCQ9oJHWOe0
	 7Yz/eylviMB/wGz0OK5PWGOLdTv8zLxHQ8nzvVd5Jgej1JfAj0RFBRO81WOCvmWe3rQ+u
	 qs49XYPmweXZDFcsiOZxGQPyeQrVwQO312V37QXwO10BODcegtkmz80qRkiqc86uFnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OfwYU1zLamrbP8fQAB/q58H+RO12DfyFuNTTCqAORuo=;
	b=cvwen3qv7+nsvREeEhxOcWBkskewtDwtt/Gi+EnVLy9LOT8IbC2IX1vP+E8h30oOmKtK
	 JGsTd6+u3+cAXBzmq9GUcUk4E5XdIr+N2nxLWqfLCQIcJ6jsi9tIfbXYntHNNzdpc8gUe
	 xjaehrG+ZhnxctxGm0bwpn3Pq+bYSizfyHXLDdtfgfGfGAsQDhslGgHs2ZAykp5O+X5uT
	 Mh8lMSOpycsnF92IuV2YYv5EvGo0cI3JyZHZ+Rfr3f+Ppvo1aqVSQ2Q2ExvlrLh3HK0nt
	 rsi3Lcq+NEvjzm+KCvpH2OvMoTFz9TxwIq7B8/oJCUkH3+ikChdacGif9yO0TFgJR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eO+eVowA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84619606A32D;
	Fri,  4 Dec 2026 12:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eO+eVowA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18CC1F00931;
	Fri,  4 Dec 2026 12:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388758;
	bh=OfwYU1zLamrbP8fQAB/q58H+RO12DfyFuNTTCqAORuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eO+eVowAR7RnArYvNLySMdG7rT8R186uKYApdzyTAyQBaLGrcLNcExFgFfeIrJMzl
	 n1w3x+b1rrH5AJCmHvouYx0xhxVigCjfgSALPN2jJUWfUTt5gOC7e2nV2PuyuQWFOE
	 Fw5a0BAkZJELgCjs2tu3eHluAmCuDzwe5H2o+Gqw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	liuyong <pkfxxxing@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0741/1059] smb: client: validate descriptor headers before query result allocation
Date: Fri,  4 Dec 2026 19:04:32 +0900
Message-ID: <20261204100703.178307606@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: liuyong <pkfxxxing@gmail.com>

[ Upstream commit ffb59029c0d52bf76fdd2678f5d6fd13e26220dd ]

query_info() uses the server's returned length instead of the caller's
minimum when a dynamic result is requested. A zero-length ACL response
can therefore return ZERO_SIZE_PTR to id_mode_to_cifs_acl(), whose
ownership-change path reads dacloffset before checking the header size.
A KASAN-enabled test shows a read at address 0x20 and a kernel Oops.

Validate the returned range and the caller's minimum before allocating
the dynamic result. Keep the reported length zero if validation fails.

Use the security descriptor header size as the minimum in SMB2_query_acl().
DACL-only and SACL-only xattr queries do not require owner and group SIDs,
so enforcing MIN_SEC_DESC_LEN would reject short descriptors that these
queries could previously return. The rewrite paths validate the required
owner/group SIDs and DACL separately before using their contents.

These issues were discovered and fixed by Qihoo 360's Tulongfeng
multi-agent system.

Fixes: 9ee2afe5207b ("cifs: prevent copying past input buffer boundaries")
Cc: stable@vger.kernel.org
Signed-off-by: liuyong <pkfxxxing@gmail.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Replaced struct smb_ntsd with struct cifs_ntsd in the min-length check and macro removal, since this tree predates the rename. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsacl.h | 14 --------------
 fs/smb/client/smb2pdu.c | 11 ++++++++++-
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/fs/smb/client/cifsacl.h b/fs/smb/client/cifsacl.h
index ccbfc754bd3c7..fa6bc6d2709f3 100644
--- a/fs/smb/client/cifsacl.h
+++ b/fs/smb/client/cifsacl.h
@@ -182,18 +182,4 @@ struct owner_group_sids {
 	struct owner_sid group;
 } __packed;
 
-/*
- * Minimum security identifier can be one for system defined Users
- * and Groups such as NULL SID and World or Built-in accounts such
- * as Administrator and Guest and consists of
- * Revision + Num (Sub)Auths + Authority + Domain (one Subauthority)
- */
-#define MIN_SID_LEN  (1 + 1 + 6 + 4) /* in bytes */
-
-/*
- * Minimum security descriptor can be one without any SACL and DACL and can
- * consist of revision, type, and two sids of minimum size for owner and group
- */
-#define MIN_SEC_DESC_LEN  (sizeof(struct cifs_ntsd) + (2 * MIN_SID_LEN))
-
 #endif /* _CIFSACL_H */
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 82052c5a0ea43..521a67a21b3e0 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3769,6 +3769,14 @@ query_info(const unsigned int xid, struct cifs_tcon *tcon,
 				ses->Suid, info_class, (__u32)info_type);
 
 	if (dlen) {
+		rc = smb2_validate_iov(le16_to_cpu(rsp->OutputBufferOffset),
+				       le32_to_cpu(rsp->OutputBufferLength),
+				       &rsp_iov, min_len);
+		if (rc) {
+			*dlen = 0;
+			goto qinf_exit;
+		}
+
 		*dlen = le32_to_cpu(rsp->OutputBufferLength);
 		if (!*data) {
 			*data = kmalloc(*dlen, GFP_KERNEL);
@@ -3837,7 +3845,8 @@ SMB2_query_acl(const unsigned int xid, struct cifs_tcon *tcon,
 
 	return query_info(xid, tcon, persistent_fid, volatile_fid,
 			  0, SMB2_O_INFO_SECURITY, additional_info,
-			  SMB2_MAX_BUFFER_SIZE, MIN_SEC_DESC_LEN, data, plen);
+			  SMB2_MAX_BUFFER_SIZE, sizeof(struct cifs_ntsd),
+			  data, plen);
 }
 
 int
-- 
2.53.0



