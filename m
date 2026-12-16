Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444705;
	b=xw0gsACsS4NZKoml58sQ7mhdmRu5QFun8DsL439LoQqvWk431wwF5mSdcIuLBDWdqXYG
	 ayIxArwUD4SWSopKaT1gNkTyVtJq2MFhRQ+SlHLSDtQSm7vLVWJ8u10w2wb4ruzL7ppxz
	 il7XVBTd9r2lD6r0EuJGDJJ2iiqjtFPorKsI2QgiQqkFDcFxgZU9M64SVB3lz9fBRQG13
	 bRBGmMxLAiRDk/mA0aSvA+eDMb74HmfKuGYXLuXq8XC6X9xorxYBaoLlhDl/rr7JGIS5G
	 EGQwpvMhrlU4SM3RF1N46RH0p88n2cwqe1ry2uS3oyiVdXuaopFhcAFCMuQXsJuD+Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mZr3JuX7wsAbgfhDTHu7TESHMEs+gERh9aZZOJVjLyA=;
	b=YHy6705B6slOmrjdTn0jXCR/pvdNpDGQHFt73cuYKIPmsPOEQnlBi/3lJkjo2Po7dBuF
	 Y3OPazUE9Ow/5lHfZPBV7RipXS4kIr506GDXlQdHWrZ84AdQBxYc7OpZErKLs+YzkMzOD
	 KxD9JDsE/jztXO7wcmuvUJyJ5iLNYjINvKEPxwLFOfB6HOgf5VU0wfrtap4+fBqM32G1i
	 YvxYV1v2gmNulmvlyKX9Yim9maSOwwfeNVGcMoMqcHpkQrlgAGpUgLkUXhikbSarrePyt
	 MyJFwHX1c3uCnDYQr8N6y88q1JWPmGJN8vfZmpO9KN7WBBYrixhH+FWnkMqZFRHSHQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y7ME3rjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFC1606A339;
	Wed, 16 Dec 2026 18:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y7ME3rjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0881F00936;
	Wed, 16 Dec 2026 18:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444705;
	bh=mZr3JuX7wsAbgfhDTHu7TESHMEs+gERh9aZZOJVjLyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y7ME3rjZsZo16Dr0CSpXWyFhjXYJo5A4IpPM0KBPDiDgVjbdOQrB68Cl2hxXyXiKb
	 ZS4GZM+62op3rQDIfu42l+0dd4+ZXdHxj34Av+jgeO7wsS+GhS5vOFcoy9zdJfItp1
	 bwp7e7OzOyvnVv3yRU9PXLvhmm+uKeF8v7ft85pY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jiri Pirko <jiri@nvidia.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 200/540] team: validate the length of U32 and S32 option data
Date: Wed, 16 Dec 2026 15:47:37 +0100
Message-ID: <20261216145251.696331953@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wenbo Sun <sunwenbo@cmss.chinamobile.com>

[ Upstream commit de9886cb02f3efeba86a9c6f5f9f6a31d8b006fe ]

In team_nl_options_set_doit(), the policy for TEAM_ATTR_OPTION_DATA in
team_attr_option_nl_policy is NLA_BINARY because the payload layout
varies with the option type.

For TEAM_OPTION_TYPE_U32 and TEAM_OPTION_TYPE_S32, the payload is
read directly with nla_get_u32(attr_data) and nla_get_s32(attr_data)
without checking its attribute length. When userspace supplies a
truncated attribute (0 to 3 bytes), nla_get_u32() or nla_get_s32()
performs an out-of-bounds read past the attribute buffer. Conversely,
oversized payloads (> 4 bytes) would also have trailing bytes
silently ignored instead of being rejected as invalid input.

Validate that nla_len(attr_data) equals sizeof(u32) or sizeof(s32)
for TEAM_OPTION_TYPE_U32 and TEAM_OPTION_TYPE_S32 respectively, and
return -EINVAL otherwise, consistent with how NLA_U32/NLA_S32
attributes are validated and similar to commit 5bef3ac184b5 ("team:
better TEAM_OPTION_TYPE_STRING validation").

This issue was identified with the assistance of an LLM-based code
review of Netlink option handlers in the team driver, confirmed by
sending malformed U32 (notify_peers_count) and S32 (priority) option
attributes on a UML kernel, and verified after the patch that
invalid lengths (0..3, 5, and 8 bytes) are rejected with -EINVAL while
valid 4-byte options still work as expected.

Built with W=1 on UML, x86_64 allmodconfig, and x86_64 allyesconfig with
zero new warnings or errors.

Fixes: 3d249d4ca7d0 ("net: introduce ethernet teaming device")
Fixes: 69821638b274 ("team: add signed 32-bit team option type")
Signed-off-by: Wenbo Sun <sunwenbo@cmss.chinamobile.com>
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261113090108.175889-1-sunwenbo@cmss.chinamobile.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/team/team.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/team/team.c b/drivers/net/team/team.c
index c48a7038c0522..26c68b0b3bd74 100644
--- a/drivers/net/team/team.c
+++ b/drivers/net/team/team.c
@@ -2784,6 +2784,10 @@ static int team_nl_cmd_options_set(struct sk_buff *skb, struct genl_info *info)
 			ctx.info = opt_inst_info;
 			switch (opt_type) {
 			case TEAM_OPTION_TYPE_U32:
+				if (nla_len(attr_data) != sizeof(u32)) {
+					err = -EINVAL;
+					goto team_put;
+				}
 				ctx.data.u32_val = nla_get_u32(attr_data);
 				break;
 			case TEAM_OPTION_TYPE_STRING:
@@ -2803,6 +2807,10 @@ static int team_nl_cmd_options_set(struct sk_buff *skb, struct genl_info *info)
 				ctx.data.bool_val = attr_data ? true : false;
 				break;
 			case TEAM_OPTION_TYPE_S32:
+				if (nla_len(attr_data) != sizeof(s32)) {
+					err = -EINVAL;
+					goto team_put;
+				}
 				ctx.data.s32_val = nla_get_s32(attr_data);
 				break;
 			default:
-- 
2.53.0



