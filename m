Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440791;
	b=frcuMa4HNx+W1LV6LK3HRzi5hE32mmSqpOLxIbNqgXobxwLJz7zDo4pWIUniynbSaSYe
	 YMB6U3THLvEoO9mlBEZu+5K/oDHqaDlCJyY87aOEOuK8Rey3hukblHDwQFeZlE+9x79Js
	 a/OMpDkw3MRwdkrma9ZuwveNheTRMj+DlJgjtK0+zYO5meOzDowtkw60jto64NCrkLTSC
	 n8aQIF9N1xNP1NltszLysQ3lF1YfzD6cxpnaLWJrFwpMjDCLKIxtDCoTCRlQZaRmIerfS
	 PdMzwKLChUeL6Y9fMsXwqijjQWoVn6VkCxUrfSlKBdEl8pGQzQZNGPLXbq8LsyPSRiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oV6XXhXdpXJyhJWnKGvXLnLOVDr7RM4EvOq7aXmbUk=;
	b=06UzsNgV6SDfWZaWNeoDqwcywkrjJLgpKTCuBoE3KW2Eu6/vTzEBRUqddYMY4shi6WjR
	 WSUMWC+LUyls3xhE9Mav86qTWe5Y9r2B69qsGImAkzTEX0Pww68dOCZa9bgurgC69LlTf
	 wf87V68eCDY8SXha/QAl2fpMqLkTibPUGUO75iOKD522CEpO3KGsOi8//jezXXfY0SjPL
	 8q3fUsHnNBYLkwdBntmZY+ED7H3LW57tB2f+9k/fC16R63tHI60/8hW4mdxwx07Jmcq1u
	 Wikk5RzduRT/P3lGlrhPptJ8SVpYp1fINDAkUd/9DCPNNd3gxVpLGGUy2Pbh+bhKa9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ROqQu1JU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9739606A320;
	Wed, 16 Dec 2026 17:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ROqQu1JU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F42101F01568;
	Wed, 16 Dec 2026 17:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440791;
	bh=4oV6XXhXdpXJyhJWnKGvXLnLOVDr7RM4EvOq7aXmbUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ROqQu1JU4bUWWwgLcHX8KBqK5EeR2XqqBbsMlqdX8WamGzk5/ohNB7+fM1UoIE4GK
	 SDiG8mY70qaMuUr63k73/sO8gF0GlCNRbupqYgI0Nm4sDXW8MatgpdzdtaVgK4h7sk
	 SitjnQm3RdjYP5NreHbvGs6MsjBQBcFpihbNzzV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 195/747] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
Date: Wed, 16 Dec 2026 15:44:25 +0100
Message-ID: <20261216145310.983135262@linuxfoundation.org>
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



