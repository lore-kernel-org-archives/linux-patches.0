Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441020;
	b=XrTQ7tGq2Rryym/JVSZt4TjNLxS/wGXzkb4Hj9PKvUugr8GF2JalK+n1pL/0qR60uP4k
	 fur3uZUykUljJnrLNznl+LUBC+3dPIyhayDjCHX1/u6m2/6RhVz4UlvIKS+V4SPZe/Rf6
	 rVoBkOs4zW/ogg27jPm7FwFYDfATLpAXnTPrJUQAvreddhFxbhx17LA+48cvsHhmNw7eK
	 rYaphbVIpw56d4fUBbSJdaIrw8g1ZsjsZ8mKW0l1IfOYWdovizrcbYJsmkeBODRx7fkyD
	 IxezdspLVrEp+o7CEz35508Q8tYfP70eNHisqlILfGR5SNnDt3ZNNZJjRQl1hWgCdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0c71mJQezmivsrv0SR58w3u2CYJDCYCcsX/MzKBA4ZI=;
	b=0zE9tB7AXDrwC1FK1I6t01gwt6dUHuPo4RzKJ7frQm6PYE0XRxsDs2Ba5pvrbkwjxrmC
	 dcoYIf1fzcZNoBQsQnng+h+ocqnjk2jtPlq8RA412RERu2HQGxYDvN48bA3xI93T+T6hv
	 E/wpJppdZeRbG9AEIjOIjXjK/+Y8NsLdmqW5t4pEOW+5SVX+rhCMcvo4hDKhnhkuf1cKz
	 GKcLrxYIYD8UdMY0ofzXbL0EfACwOr1oCB/bxLlFZuvgIt+c7GG9yUG1o8/0KcdKxkBD3
	 zkggAF83hIH1ELYgUYWYFVqG4sTYtyFcuRZsd6RuAw89mdgELC6sLc8T+TgnLXUv5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KfWZrDLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964F1606A320;
	Wed, 16 Dec 2026 17:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KfWZrDLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92731F00936;
	Wed, 16 Dec 2026 17:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441020;
	bh=0c71mJQezmivsrv0SR58w3u2CYJDCYCcsX/MzKBA4ZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KfWZrDLI3ZjhJPZJB1NNY1Hh39c9oxfQxvu/ibbU5O+efskMuYCTdxgqREeyHiMn8
	 JW6s68nRjau2qWbSlsViBHbmH48wf9N4mMa5lSDGjoZb9qHhf6RQWUDlbQyGh9BJFJ
	 /azXsD+BCF2inZtNLGycLVkxYfDEHVecikvh507A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jiri Pirko <jiri@nvidia.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 276/747] team: validate the length of U32 and S32 option data
Date: Wed, 16 Dec 2026 15:45:46 +0100
Message-ID: <20261216145313.358317694@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 5a798a2134fbd..4528b75fc63d4 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -2751,6 +2751,10 @@ int team_nl_options_set_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -2770,6 +2774,10 @@ int team_nl_options_set_doit(struct sk_buff *skb, struct genl_info *info)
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



