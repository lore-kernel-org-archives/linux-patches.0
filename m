Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438263;
	b=FtZNiF9Hym5w+XPOs8stHS/o/yU3Fji+rl+Ry7tKB375dPtJyJLMNL1jab7fKumxfO97
	 NI9dnKKA6hRTPhYbpAxpTEOkSesljb4mKxSQN94uocFq+V18SDmnm9FXJStECBwczGg04
	 g6QoBA91NG9FQmZ6fEm+k7Wz0OmuqZPbGCnaor9U0gOHX2vuqsC7sAdgOSIyFYK9NdKkk
	 h0FK5Q2toIpoKM57cdBR8GaBxTFg8KaAiKTIGippF7ihQ0WX0AaBndeFnNGNMGRxsSTH7
	 g5Dvdsw72VsHu5qwOfrmkvL1aD3F8gV/xqDo+v9G1aAYAMvQR+3Xs6aYndmDbEuyFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZllSIXk0u2+SYTrd7nuGP3YeUdxGbiT+hhp8jd3tM8w=;
	b=CtxBlqnPVBu60jEvI6tTL4RcQqAlZO8lwC+7Q6VKrcDfERb4FezJbuYlMh601HtrPlv3
	 94zvJnR47CPim8P7TfZRZOgiX0RpGRHltMP9FP+GwR9VrhJhdLztqTAjH6IFfT94RqbNb
	 EsOJEjtyjTp/2/4dKiy64dx5xdPP1PtRKmYfI69a/BZ8r4MmXM2gvsuzHrnn8BDSJP0XX
	 0RAYbL4BnmGbZz0eF+mWEy4IcAXk+ZLTHout+5k3qSQnVQ2iWb7VX/mbzZJQr6qxSWqs9
	 LwiVHZcTVRmXzuNAQglx9GFwa+EZhoRLrcs0ypm82mOjUYLYeAjlX2lCJI5skHkDD2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2RB7ayV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FAB606A31D;
	Wed, 16 Dec 2026 16:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2RB7ayV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B141F00936;
	Wed, 16 Dec 2026 16:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438263;
	bh=ZllSIXk0u2+SYTrd7nuGP3YeUdxGbiT+hhp8jd3tM8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2RB7ayVsJdsGZ3bJ8rq26z7nToKIDpuVKkjrFWYhEDlBtfQc0RjQTm2n0TlxquWN
	 RElYCZWNqBP13BWoxxQveuksa3g8DZ01XyPnrrSayywhxM3E0FSaIocBMIShC2cu6e
	 HJEoQ3jTfeHl5Kd0IGPTNm6xW17Cm88PDK/+m/qw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Jiri Pirko <jiri@nvidia.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 281/986] team: validate the length of U32 and S32 option data
Date: Wed, 16 Dec 2026 15:42:20 +0100
Message-ID: <20261216145336.082915531@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index f1d45e157efca..932c30d6c9470 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -2670,6 +2670,10 @@ int team_nl_options_set_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -2689,6 +2693,10 @@ int team_nl_options_set_doit(struct sk_buff *skb, struct genl_info *info)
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



