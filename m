Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916675;
	b=rLc9Hnf0+bR+RJWpK5rnv4rl3VGJqp/tc0lU4Agc18MaR9lqqBPG7bhrwzGRgYIi5AKW
	 FFZ/t0MyQ55VXay6aH7bWbv9kCZtLatIKeY7q6jK6ddnF1tAc2R6PpnSwANNGrVJp8NFO
	 +oBDIbGLAlKYtx187eGDugHJBJju6adPcal00BjDdsUsCJ/PbEvNqsXwjQDbo2ss3/F5M
	 xeM9wKlSUTogELZFdaNCctWJV03/d/Qodab+YIc0rvav1tQ6LE9JGYPotNHbEz/GZ0BEk
	 9HuE8OAqwM8DN6dY9p1yYMz/iirB5GAgBYYyzPYRANB8HXjWfMlD3sVxBZqEnq8jhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dt/shLSpHdwRYH/S1ZMWqKOl5kG5ejPzoJgvPpHDF9I=;
	b=xzTkk3JQEmKc0V1xnzEOLzSp7QUc9vX2cXyV+nhX5amWXmhHZVbeGh1+9nJ0U97jkFoe
	 +Yd0H+0Bu0GCcJgLateI2y4OT+ZxDXiDKggucey1uJPXTXhneuCHKIYJgCEryWci/95H2
	 UsdzwKfIFkmfG/rwqym+6V4VPH6hEfEaaHgbY6wjXi2/Jx3XcZQY+Cx5MlXWbgvTQxlwe
	 kKXaalORL5ShGpCp1YuKgTN7hU/ASNpkzEaoh79qdlL754lcuvJd6w7jDN4OX0KmDxdJq
	 K4i6vH0ER4oMKw58ydiLzAYPTLPrD96aUMcCRBjqZEGMo+4uoLx9r6jRD9WAkjHtUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uTuWTA+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49296606A31A;
	Thu, 10 Dec 2026 15:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uTuWTA+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DBD71F00936;
	Thu, 10 Dec 2026 15:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916675;
	bh=dt/shLSpHdwRYH/S1ZMWqKOl5kG5ejPzoJgvPpHDF9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uTuWTA+a7l3vz5NgZesokc+XiGGJKgSFjQrJM8UlZnzCEEnV+3kLLQWoNbEsExZ3O
	 Cq9n1hAGEh0ZI/bPXpt3NhMfefaZj1e7U455dguEvVBaEo+jN4hicpJPZFfDAIf8FR
	 HnFF5el/NLe4AyLeASeL1cxMkYOkCOb8hI92aY6U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.6 459/502] netfilter: xt_IDLETIMER: restrict to init_net
Date: Thu, 10 Dec 2026 14:40:07 +0100
Message-ID: <20261210134035.279452533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
 


