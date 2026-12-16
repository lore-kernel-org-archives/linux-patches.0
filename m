Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433285;
	b=bybOXx+zbn8luLmeteHuJEzF10akh7X+9os8qcBgFp3C1QxjkTmNIaYy/HSk3F58sLFy
	 frJOMrIp2O+h+jWrf2AahPueKTDDogvY76CNXgaCQzoI0rXhYmNaigRxxlMRZHmIXkrv7
	 2se70E8ms4KKOmMldV2XoX+HVCZ25rWhJXtXnb/nfP9Zhr5Pux/G4+84at9JB+pdRTztM
	 od7hPkxbr+KG7qTIX4yGeFnNIZsJZHvZXoB9Oxt94D/ZWBz2bhUN4wUkS0BkWEjEn0ign
	 6pOKSTalKfBDgFjqjVOID/xYRw10JWHaVdV5MlAznjPxFbo+e9CCZjxz9k8OifsrzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+HxVKuDO35uQB4WGyDCp21N0kFF+SJgoHxb181b/rE=;
	b=y5pxyHgfmYzaL/lFRbG4ziVDwfTJnFW5WNTqeF/8IW7GO6f2VMFuHJ3or2bi0INQqzCS
	 SATn3FctE1aN6X5SLbzmKYsK++GdzZ82fnO4RQirHz/iD+yPvb/S2FDMYLByz6J5l2V1S
	 P2Lu94JVX/ZhFQGWXmPSRgAyRg4jfCe0AHTc5ADYqAXfUjn5b7NkIYd7FGqeSdN6OVGQx
	 mFAt/03YBj4NPtySumBDSUyD6o3h56SaATsALPr+zU7E9fiG9hWEu7nWrv/QfefRv0JGF
	 a1D3X56HSjvaknvPx6dZ93JCyYQ426skYmfsGswOO0Ii7LIMJ9rynDeUVnY+sm85odg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gwNTB5sB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012D0606A31D;
	Wed, 16 Dec 2026 15:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gwNTB5sB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5738C1F00936;
	Wed, 16 Dec 2026 15:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433284;
	bh=P+HxVKuDO35uQB4WGyDCp21N0kFF+SJgoHxb181b/rE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gwNTB5sBjlOWl2olWbgX3aYi3jWtaZvRc0HnYso59bmGQuEk0HQHblZiHXy6X9QaJ
	 m4hvL0KVssN4tvc5SecuPODMErqcy19zz23mQ0kejX0w8yC4RG8suSQj5Mi7XFFVn8
	 yTcgGF0Vu3WsZTiouE99Bbk+TnsMN37GYHu/NUeQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0149/1124] tracing: Order var_set against the variable value in tracing_map
Date: Wed, 16 Dec 2026 15:38:10 +0100
Message-ID: <20261216145346.313760241@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

[ Upstream commit bde71e1d3d0548474616697e2dc1869451e4b48d ]

tracing_map_set_var() stores a variable's value and then sets its
var_set flag; resolve_var_refs() tests the flag with
tracing_map_var_set() and then reads the value. Nothing orders these
accesses, so a histogram trigger on another CPU can see the flag set
but read the old value (0 on a fresh element) and record a wrong
user-visible value, such as a wrong latency. This needs two events
with the same key on different CPUs that are not otherwise ordered,
so it should be rare.

Set the flag with smp_store_release(), test it with smp_load_acquire(),
and use WRITE_ONCE() for the clear in tracing_map_read_var_once().

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://patch.msgid.link/20261205132441.3471472-1-zhenwenliang@google.com
Fixes: 2734b629525a ("tracing: Add per-element variable support to tracing_map")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/tracing_map.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/tracing_map.c b/kernel/trace/tracing_map.c
index d7922f40dbe20..035527f991d9d 100644
--- a/kernel/trace/tracing_map.c
+++ b/kernel/trace/tracing_map.c
@@ -71,7 +71,8 @@ u64 tracing_map_read_sum(struct tracing_map_elt *elt, unsigned int i)
 void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
 {
 	atomic64_set(&elt->vars[i], n);
-	elt->var_set[i] = true;
+	/* Pairs with smp_load_acquire() in tracing_map_var_set() */
+	smp_store_release(&elt->var_set[i], true);
 }
 
 /**
@@ -85,7 +86,8 @@ void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
  */
 bool tracing_map_var_set(struct tracing_map_elt *elt, unsigned int i)
 {
-	return elt->var_set[i];
+	/* Pairs with smp_store_release() in tracing_map_set_var() */
+	return smp_load_acquire(&elt->var_set[i]);
 }
 
 /**
@@ -121,7 +123,7 @@ u64 tracing_map_read_var(struct tracing_map_elt *elt, unsigned int i)
  */
 u64 tracing_map_read_var_once(struct tracing_map_elt *elt, unsigned int i)
 {
-	elt->var_set[i] = false;
+	WRITE_ONCE(elt->var_set[i], false);
 	return (u64)atomic64_read(&elt->vars[i]);
 }
 
-- 
2.53.0



