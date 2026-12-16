Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442754;
	b=a2Vh6mBRAASkM0YznOysSCCYLYyqttRWB3EdkBJSpqFEBgXYOHAXAi4y6PPkXbEa7rH7
	 UbXm5z57LrCKRrfYDv/5JChBjLCOcdFYbnVK7Bf/ZdcDHR8wOZzdMNG1Xcaotupd5hRow
	 fxWYzdBloBZvxvGrxgPGs+Ty1I8JQNcozNsZsOfG7saSYMKkKwCqZiDqqprOOAAPbDSAw
	 iBhnrz+vp+VlFFgO0cFer9AM7FEFB0w9b12w+g7ttZy6DbZo3H4alk8X3Z5ZlPjsQJzFK
	 0AmvTk2sWm0ODejb/ZReGPyhqHKbfjlhnOH3cHOcUyWESkWwAANVvaf/0pR5TiKhfTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMrmLAQqvmEh90apj/ZRoOK5QWEGfMrCFaezTXaAhpk=;
	b=cL86E56yRTYAURAMJ/dCE4ty9ZG9s0Hvpo45YZUNLi9PI6lYRtTN7g+BZAnPmeMjl4Un
	 Lz3fJmdRMpuNluUUjkUSzcN9wmHkOuGaBclgq95RveNfvSea4vq3kOemkaUlJcySdUpHq
	 uxPoM5NItfDqbKsXZEPA31+zVeKoScpbMykXtrzwpvSIFpsb9tR2WDR5iS3Qk6jvyLNLO
	 LqCppMUtuznXtoTer8aO9J7GRri0ZA//1FAm7hrAZQbJXVgiJsHAvCAf1IPj1UDClSG30
	 Y+I/RvHXE+Y2VuR9cQ9brAu8QkdBUE4iXIaL+Cu5yBM+9KHFsCPQvt/m/UjiJ6siQLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cse5WcDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC64E606A320;
	Wed, 16 Dec 2026 17:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cse5WcDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDEE1F00936;
	Wed, 16 Dec 2026 17:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442754;
	bh=yMrmLAQqvmEh90apj/ZRoOK5QWEGfMrCFaezTXaAhpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cse5WcDsepfRdgfFBk01lk+d/cr/1r183Tr7/t9/cN0Yun4VrsqwCBLwMosuC/0EI
	 awdVoJO5XzP5MyM0kGabFnWyggggVwNSW3gcpXA/RhQL0UOBJaxlaIALr12Yh1fUrz
	 lhCMJlWfsnrXCshmwOEuFui+ChDJOrNuvGCz0Wp8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 148/631] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
Date: Wed, 16 Dec 2026 15:45:24 +0100
Message-ID: <20261216145258.063874572@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

[ Upstream commit a7d4471f85bf2a01dc6f1c21c6eef79014b7c75d ]

TRACE_MAKE_SYSTEM_STR() defines TRACE_SYSTEM_STRING[] whenever
<trace/define_trace.h> includes <trace/trace_events.h>, but only
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM(), and TRACE_DEFINE_SIZEOF()
reference it. Headers with only DECLARE_TRACE() leave it unreferenced
and trigger "defined but not used". Mark TRACE_SYSTEM_STRING[]
__maybe_unused.

Link: https://patch.msgid.link/20261210180542.276431-3-vdonnefort@google.com
Fixes: acd388fd3af3 ("tracing: Give system name a pointer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140231.8CZpEHiw-lkp@intel.com/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/trace/stages/init.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/trace/stages/init.h b/include/trace/stages/init.h
index 000bcfc8dd2e7..13176d7c19544 100644
--- a/include/trace/stages/init.h
+++ b/include/trace/stages/init.h
@@ -4,8 +4,8 @@
 
 #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
 
-#define TRACE_MAKE_SYSTEM_STR()				\
-	static const char TRACE_SYSTEM_STRING[] =	\
+#define TRACE_MAKE_SYSTEM_STR()					\
+	static const char __maybe_unused TRACE_SYSTEM_STRING[] = \
 		__stringify(TRACE_SYSTEM)
 
 TRACE_MAKE_SYSTEM_STR();
-- 
2.53.0



