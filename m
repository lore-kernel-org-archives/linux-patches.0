Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913619;
	b=aW2aY2bOXub8gn2EQGcagPRqnlnP6L8kOLOm36MZsZeHddTMgYEF8g9q3yLkr4tJKE7I
	 U4WGmYmtH91ebeNg8IA4y1jS2lLlx1UyKSFQl1TJb7OZA3LHGmBaQb1tNmMsqNg1qj0+r
	 l7GnWjZPQseOT3nUC5VgC12XMPuwgxF6rncnJXSx1eLOXbf4meV6gwtdR6Bml+2TLhMdI
	 4LodCrp2dB+99xzWMJkXeE8VOAWsnWt+88TwVNIzbTyYPtsVA8qw4xrnNFpJgDD7oXVOg
	 eenvU0kyb3bxgtfmArVjui+0bA+A45nsLeJZTLviuf/PUQqvmpf+eDGIjCk+nGG+XQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UsQoRNV6gnUkL+xKTeIzWDCzikiXF5VgedsFBu0h5L8=;
	b=B+NnbzLPvfTMRgpHyY/nGGZ5q1/594m4q01rHivK0KQuddaZU5qLDPGdQVk5IyhXcddS
	 44NhWlj94vrr4DFCMLHQ0kraxNEvSjmq0JXJEwH3QKeNGLW+nEFQGj4qqzJi/hTqQVWoN
	 jgiFFIiXYp2tEAwCb1KF5bfFrzPTWYcBYsWF4iY+hY3x0XXPbS5SZu+uqArP93OpGrSzL
	 5tnWbHOelW6MqKsrLfDRKz7K6t3pi9FMrXjNoArfUkN/y+1VJoXiz6HrLfSocbljW39li
	 1fslxNHDgDnBU6YJj0u7oedwVDeEBA2gvTF4NmwU5mMoXbmiavwy318pbpcGoK9Ot2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U0Pu5RQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84720606A31A;
	Thu, 10 Dec 2026 14:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U0Pu5RQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881C71F0092B;
	Thu, 10 Dec 2026 14:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913619;
	bh=UsQoRNV6gnUkL+xKTeIzWDCzikiXF5VgedsFBu0h5L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U0Pu5RQ1hAsHcttrWKfJXPyUAYnRxg3S8KP1OSWlSghRapIkV+ALLzRE13ADfMPur
	 lKY61dzw9vzvdThX32ffrGV1IcIZsScC7gpPgYdrwBCnrdD/M/MZFiB/Rjjqjgt5mv
	 8kp5zr94bDHxvf+k8gqYW/tc5imnSQ0ZZb8WbZa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.18 522/588] netfilter: xt_IDLETIMER: restrict to init_net
Date: Thu, 10 Dec 2026 14:39:54 +0100
Message-ID: <20261210134045.188843094@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -308,6 +309,9 @@ static int idletimer_tg_checkentry(const
 
 	pr_debug("checkentry targinfo%s\n", info->label);
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	ret = idletimer_tg_helper(info);
 	if(ret < 0)
 	{
@@ -350,6 +354,9 @@ static int idletimer_tg_checkentry_v1(co
 
 	pr_debug("checkentry targinfo%s\n", info->label);
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	if (info->send_nl_msg)
 		return -EOPNOTSUPP;
 


