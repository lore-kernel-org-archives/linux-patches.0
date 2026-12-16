Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437909;
	b=GV0zT0ZqZX9HYl1OuU/tHhmu6c6XQybsuOBYchzXeQ5/P8m3vFgfkxiQyrBIGdhDXUsZ
	 tdrTybCaRqjMVF3EdKl91XecsaxuISg4qVgoXmCU0qYsVlKCGvK4tgBtTTfyWhcDEFjho
	 Xz67gnzaT2kzCOzcuumMuHSbs3lTvrSFodhmIPKitsTwqDnt56u1U1e5IRLI5Ly1Sg3yK
	 ewe4Adlzc4w0/a+BSijiWN139LgJeI+fAK5XFvWTf4pH3GXwDXf8a+7dXBr6WJ461DK1z
	 s6CT6slTLagDhEsfN2aRtElEphi5v9Al7G867SoeaKY1XkrHYr2H8CSV4Ln7RWXGb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nT3X8pARgVbu8An/iVCLxV2JhBvQSQ62fTc78+vCrJc=;
	b=G5FVdNllmWEUq0N0lMZkdwPsl8HTpdjd5aNtFR/dWpYjq9NrDConcfVRO8uCpfpAm9GM
	 QSxyCuibbJgstVs4MPYBJ75AYLRKjObAF97L3176z7eDLHcmZXCky02P5Nx6uXIj4I9KM
	 xUquhIu/3IvaFaZKBs7hpI156F64ZcypTApnGzV9B9prSe4T+yRe3AP4ChfvQmxr+sqQz
	 Fy2KCWH1LcgXNpafzCIEYGsyvOb6oNVV5jT3SAOdPxvBvFuGEZhxAwK/Qg2BuU8tN/jKT
	 2GF+jQHg4iPHz2cW+2ZP3nTMV2uUicAyizzqDcTp8RNQ4ab4xvXxnNfkg8sDjXvOxaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2VcPaQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF52606A681;
	Wed, 16 Dec 2026 16:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2VcPaQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15A21F00936;
	Wed, 16 Dec 2026 16:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437909;
	bh=nT3X8pARgVbu8An/iVCLxV2JhBvQSQ62fTc78+vCrJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W2VcPaQc+zaw1O2a+Ia3iXVp5A0oqwn9flkHbEgOx4wytY2RRuCpyaraxEgA0DmiZ
	 +wXIoeX9+2TCgrXQrwv0Q3boWKVZGDA1otj0AMBOew2RlaUSQEWGzt3gurdISZATsl
	 zARV+XL1JP/iRkgmA0OY6Al3b3xjd9ig/oO6rxbw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 155/986] tracing: Order var_set against the variable value in tracing_map
Date: Wed, 16 Dec 2026 15:40:14 +0100
Message-ID: <20261216145333.274135380@linuxfoundation.org>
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
index ba52813ce51bd..dab4ca11459f5 100644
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



