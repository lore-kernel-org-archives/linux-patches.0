Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442940;
	b=L8vSLiFnay4elv8M9EnwGKh9INum6Q7ooF0fh+LIcvgu+Ed/dT0W5bmyZYzuIvFGvyjH
	 Sh2ouahplJksFQ8PtUhGLfpjruq+NWx+ThXh+HOy72fSZ2YRzI9Tb0TpaFl2ry0MAyswM
	 6mZsC7WCROYIXM2D3jnLOqv6FjKRf3cer7kl8j5if1nNOjJwmxa5iEhfVz4bbdVu5SEDj
	 3CIidIkjr6sIaDDzHs95ZwLjRtB6vXYKaedS4lg6ItgICdorsQ4Gn/QG+JTMZz2F5bcXB
	 9z/Cna3vDyGDI+LkxBjBUohNG+2fcFHefb4axzRqfM/lMUrvTGLE18oQKyYWFXqJp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3b6sme3xkEWTMYNYyFB/wbNUJx/yqW0m/aWbFWHptHU=;
	b=Wkh0MmLbIBZILWAgsx9ArQqgPMdrvDJcKFl+o4xnL1i4lTJGZsTG0jE6QsRzpNWhqdeZ
	 Y8glNAIdb/eD6W81zZci2E8WUxBBbRlAe4Wa+/grG4RSb50MOEbsB5raoXd6hQiktdR3H
	 gsBD5hYK9m62ChRhGCddabY8Nw4Ik8fI2HDQ9EVtSNA+EcY/6nnwlttga6cuBqQkzLtFu
	 Lc3LHKJ2l7nrG8geR6tgeot6nUGw4g6gRKs0BINFpYXrmRds5OhTpjbcAFBLJtg+GvIZf
	 i3npjd1ofRON/9OahIucT+8qnJeUi+TSQfypEa0C0NQto1U0uZcFp8apcK9fuinJpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qF1sIy0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E6C606A31D;
	Wed, 16 Dec 2026 17:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qF1sIy0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D633B1F00936;
	Wed, 16 Dec 2026 17:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442940;
	bh=3b6sme3xkEWTMYNYyFB/wbNUJx/yqW0m/aWbFWHptHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qF1sIy0E+tXxJjaC5biTXJnjb8JzwciPNYrSbvrbTJSNLTxfbcOssZtHq3zb3YoII
	 9zywI8Yczu3wCq6yd3c1IVJWKab3VbcCNidHPDAVV6vLuWeOPAq40Y+TADxKxT36vm
	 svVQQp8YGOXwyb1oMS3MSPjEJNCa691eLqZAUcRU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jiri Pirko <jiri@nvidia.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 216/631] team: validate the length of U32 and S32 option data
Date: Wed, 16 Dec 2026 15:46:32 +0100
Message-ID: <20261216145259.867101572@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
 drivers/net/team/team_core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index 3ae6b6dab794a..733f980e492f7 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -2778,6 +2778,10 @@ static int team_nl_cmd_options_set(struct sk_buff *skb, struct genl_info *info)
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
@@ -2797,6 +2801,10 @@ static int team_nl_cmd_options_set(struct sk_buff *skb, struct genl_info *info)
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



