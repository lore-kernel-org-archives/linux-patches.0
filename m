Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433342;
	b=JwgQM0+UeafLJZA25f4QxxYM65E9b4Vas0bzIOSSEC9n5a//UxlX6nhtRx9OUsxvdksr
	 jP03YlziYQOhUMf6R7LtpDM/3AmXdND2+tD/trADFSSLXKLaUh5zpH0GQwy1G8bM2b+E/
	 Q55Uoi+a5JfbzqHLCbFgimsUphTI4n/LtGiArscM+zu1kRDnaZ5EcfhYL9++4nGGmtu08
	 qw83QhxMJvBgtkCNlVAXNAtvT/oUMJGdcQQKT1DOu/suCfcD9ZfVZ6iJZwsn44OfOILtw
	 vHEIlNzWeYBjxB4x/xg6EE4X9xeugggq38zTFkRYTn2d87uowTOKfTMRxzJwZTWrq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BnDvk1HxSCivJ12rUtuDtZUP/nP6kt6s6Wmt0R4eSbA=;
	b=qI305sp4OEJEMTmogpgnbNiBwP8LnyBZEuqw6PtKrL0Km/+QX/IeUKSYDeJaEepaKBQh
	 DWbzPrvmBzkpsY2GWBDnOqvp2rX8/19gboAUwchIj75HVTI9QXLRtqRgweSpm6wcy6yjY
	 +NGHo8HUsUrh/yRQ3ABIKx3T3ekR3gf9lq1YdwQxuBkZins8EwqxJO7DzB/1FRGKQOIvw
	 0ZUpaq2bi+LYMTvjnspK4tiTk/fnB/IX6ZoJE/PYUe8L7E3TgDMrRFt1iXHxhecYzihPa
	 bkqI2AowYL58eawo7IgIHD85PKzMEtdiMzzQjdvr0wSaMPj2oAKo+63cn0w3uaOyhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tn6B10Aw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD44F606A31D;
	Wed, 16 Dec 2026 15:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tn6B10Aw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE491F00936;
	Wed, 16 Dec 2026 15:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433342;
	bh=BnDvk1HxSCivJ12rUtuDtZUP/nP6kt6s6Wmt0R4eSbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tn6B10AwC8A7qJuaYJQGWFO3L4uDiFw4x9Jyl6X2izYwFjw+TrZLUGJWI1mxJHrEa
	 qxHzkx1zOIuV8F08c7CXgvKqpmrj+O0n4Jw80DNedgsWiuBkppxmoYUjepBhqY/rsD
	 wjg0a9/7JnaKOBqkxL8KbWSwp62CnphvyeQWh7Uk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0171/1124] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
Date: Wed, 16 Dec 2026 15:38:32 +0100
Message-ID: <20261216145346.843153016@linuxfoundation.org>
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



