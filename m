Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917947;
	b=LsotKOq5DDD5Uw0ywqcS2cRSc5nhqLNrfIUUco5NmyDOTZc/A/XI5M6e0ZGgTcwLPwUN
	 S7JqhKH4q+ct8NnG4p2s79khL1OAgohl55ZF5MrAkgx5t5Eq/SVke8515E/qjW4c9PVVZ
	 EM2y74RpLEJggwCFzixhqYEKW5qEfUzFCO2pJJFDKrSpNhAbHRiORrov80QP6qlY5pmIT
	 x3wI/kGNbCLd8QCSpAfP/wkRNQw5bbbUaTc3SeUlIj9GtxUubK2O5yVngzkHEDWoLHXvC
	 H9qOJ7GJ4XUxIAgnWrdnyrl3mbzDpC7kd7/5a25NEPHJy5Dla2CnXCK/rLObtyLMdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XZvjqnyRqEZprfoh4SgAQwD2SP2vz8YLz4khSVrUlkI=;
	b=I11piFUdEv49EawVL439cz3ZWVQ87JeMsMKLvkUUMJ6aI9ANdJ6eunL6iRETWyfPbXMm
	 QbYPysTOAo8qaxQqv5hqZM7SZSp0hfwCk3xmboyDH16qi0ymMCR6iuPe2zpzLyL9DZ8Tm
	 uoVep0kwEz5ST/z/pzfoXhZ0zTFUqJFKUTlHYn5J+f9wsyb2LF8QAwmhiL2LscSuIBe/j
	 MEVG8n+0sFl6D9eWTWqunoyLGVscoCqCjuSuYNb+oAmkWfotVa8pMLtVn82nsHQhtxri/
	 6p+oVl679YqlT0p8bhsRXHQIq7QX7bOfBsq0uhyanYO7cY65U9kZcTpugERGOpjw4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=si5Mg5a+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171C6606A31A;
	Thu, 10 Dec 2026 15:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=si5Mg5a+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699561F00936;
	Thu, 10 Dec 2026 15:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917946;
	bh=XZvjqnyRqEZprfoh4SgAQwD2SP2vz8YLz4khSVrUlkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=si5Mg5a+U+HJDzKl/pLbEvZyOiDsXp/ylvPCqrjCbxkfxHVu3fsWCA1WU4s0rUEjD
	 IJKCcbgnQPtyPIH1FCo7uiUuNefPgmsBYeCtNQAqJHLzUDNCFVi48kssPpGaN+iH+m
	 W5Vkb8HuYCcbzq+uNPXu4+jP8VNbnhn9mKiRsr58=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.1 411/443] netfilter: xt_IDLETIMER: restrict to init_net
Date: Thu, 10 Dec 2026 14:40:14 +0100
Message-ID: <20261210134030.991991392@linuxfoundation.org>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

commit 9f841ee30156dbfa9c3f4430be49c0ec4a5da6b0 upstream.

IDLETIMER keeps its timer registry, reference counts, and sysfs files in
module-global state, while Xtables invokes checkentry and destroy for
rules in individual network namespaces. A matching label from another
namespace can therefore reuse and control an existing timer.

The sysfs interface is global and cannot represent per-namespace labels
with the current target design. Reject IDLETIMER rules outside init_net
so that global state stays in the namespace it was built for.

Fixes: 0902b469bd25 ("netfilter: xtables: idletimer target implementation")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/xt_IDLETIMER.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/net/netfilter/xt_IDLETIMER.c
+++ b/net/netfilter/xt_IDLETIMER.c
@@ -28,6 +28,7 @@
 #include <linux/kobject.h>
 #include <linux/workqueue.h>
 #include <linux/sysfs.h>
+#include <net/net_namespace.h>
 
 struct idletimer_tg {
 	struct list_head entry;
@@ -310,6 +311,9 @@ static int idletimer_tg_checkentry(const
 
 	pr_debug("checkentry targinfo%s\n", info->label);
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	ret = idletimer_tg_helper(info);
 	if(ret < 0)
 	{
@@ -352,6 +356,9 @@ static int idletimer_tg_checkentry_v1(co
 
 	pr_debug("checkentry targinfo%s\n", info->label);
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	if (info->send_nl_msg)
 		return -EOPNOTSUPP;
 


