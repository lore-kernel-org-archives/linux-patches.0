Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384390;
	b=17P3Y3+U9tohRBrCkPomXqdavBbG4/VLUFFkAbiwhrO8f2eGbwLSAYDymE+2kjQpkriz
	 mgHUYt2cPvdSk6U9/gpFUMYXSOHEOzj4wZFtlLe0nkAynh6bGchIvkaoc7VkqysOx21J7
	 uTKyCZFLdEDi5Sk9KTTUG9Me30sk7GKLy9+E9Q9aKCEDQvpz/oAMfIG8G6znbF3MJsWdj
	 RHZdvroos5S3cdKNJDGy/QpTPDBbJlF4OR+A2zz7KVrw1b0cCDRg3HmvPlzxU0qlCymEt
	 ZI8sW4d7dlKKu0i3ZsG0ePzR8/9W7XlC+Xsm1dEmUIXKjDcCN69BkDqQDEEMWhMDIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mM4CBRrHBJNLkN7FGSLSubfeAottEQC+tKU/bNWJtg4=;
	b=J1+UvKGkf6eup6J90fS1WYX0EJWTyUbVlmdqdyi4ewnesBISDR5OUeugKmOvJhP+EMth
	 26ERn1QXI1UNGbv7UaeFV+Z2ODH0WfT2OOz52o+z3haL4+jdAIdMRyGF/9+gubJKODhzO
	 WdA4i5n2ZIQ2jhQr7AVhpyyODI9f21bkBYbiJCjC+kwZ0lGJxT0W7w22hIUT5LlvTeHty
	 J2cBC2H+vpp43oPtInaWFqFcCr8/KlsAfK3ZjuGLfUewa+z3dcTafhdKTeiL4O5m8KmqL
	 ti7xBumvoiRgEGWWrIla8LVIb27ouYOeDZXldJmMO4G6oI9WPhtTnGcOx6RIdZGsgIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aWKpDNLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EBC606A322;
	Fri,  4 Dec 2026 11:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aWKpDNLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5F11F000C2;
	Fri,  4 Dec 2026 11:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384390;
	bh=mM4CBRrHBJNLkN7FGSLSubfeAottEQC+tKU/bNWJtg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aWKpDNLv90YnblATNPZBxx/dgzKdiyCHD9rY4p7JUpO1LdaLxr4EjURNu6bvBaCq/
	 fuj8Ygv1XYXqp/Rvrjr8+/bASY8UYc7jBWi0OjlYTdgAM/jnljpNCwX0CxvTIemmkm
	 i8UC2iYeG3VmAh3uwLzjT19NSvadKa7+OC1pCjnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0129/1167] ksmbd: require NUL-terminated EA names
Date: Fri,  4 Dec 2026 18:52:36 +0900
Message-ID: <20261204100705.444329187@linuxfoundation.org>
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

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

[ Upstream commit e49296d51ccbf2ad0ed0484db1382f1d7217bd6e ]

smb2_set_ea() verifies that the byte reserved for the declared EA-name
terminator lies inside the request, but it does not verify that the byte is
zero. With SMB debug logging enabled, the name is passed to %s and the
diagnostic reads beyond the request allocation.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in string
  Read of size 1
  string
  vsnprintf
  _printk
  smb2_set_ea
  smb2_set_info

Reject an EA entry whose declared terminator byte is nonzero. Return
-EBADMSG for the malformed buffer, and map that error to
STATUS_EA_LIST_INCONSISTENT for both SET_INFO and CREATE.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Suggested-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index d9491573fc845..16e7ff0b618a1 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2432,6 +2432,11 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		if (!eabuf->EaNameLength)
 			goto next;
 
+		if (eabuf->name[eabuf->EaNameLength]) {
+			rc = -EBADMSG;
+			break;
+		}
+
 		ksmbd_debug(SMB,
 			    "name : <%s>, name_len : %u, value_len : %u, next : %u\n",
 			    eabuf->name, eabuf->EaNameLength,
@@ -3896,6 +3901,8 @@ int smb2_open(struct ksmbd_work *work)
 	if (rc) {
 		if (rc == -EINVAL)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
+		else if (rc == -EBADMSG)
+			rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
 		else if (rc == -EOPNOTSUPP)
 			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 		else if (rc == -EACCES || rc == -ESTALE || rc == -EXDEV) {
@@ -6884,6 +6891,8 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_ACCESS_DENIED;
 	else if (rc == -EINVAL)
 		rsp->hdr.Status = STATUS_INVALID_PARAMETER;
+	else if (rc == -EBADMSG)
+		rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
 	else if (rc == -EMSGSIZE)
 		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
 	else if (rc == -ESHARE)
-- 
2.53.0



