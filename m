Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387335;
	b=W87NofDclajORVij7pWPwFgbNMp67l3u+d7jyqUKSCI4IMTQPqOH5EUhJaajwPXmGjc+
	 6K5ad88VpA8SVc7Joj917CvxckIm1B7jl0GSSnPYl3lABUC7vgMduG1n1pvEbJRCftcHf
	 oIf7spU1M/W3YTt+TRunf9dzoN+ZqGEjvFJjFYzum4OlJ3kC+HEdF0X+T16BOcRl/45vQ
	 Mz6YinCh0jxO+9RbUT6mpmLx081T5xS4ra13rJe2ecyljI+jOgMeBkUfF4NG2Ps5zIRIZ
	 IxTeMskPz5x3C7PgMEDPSqaojrq/YXAtqLbJxllUg6rqnixJl6xzOOsy44C/M5fo49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3OUwsDBhUsOnI8K5+0+1rr5wCDxl8kwDULiEtRhe+Y=;
	b=wRPT6h8bOKfYg/+YtI+h7nPWXOSmizbsh5EBAVHsUyii3gBCa4oKgDNzZYsShjvzqxLI
	 1prAF1fHRgb4wxfTDkK3Qf69BQmAC/4VIwo4JFbCQ1l4vMOXFBVQbjqvRdv6E1DzmpjUd
	 EWMplvCE2xYPIwyVv6x9DJ8KjWwCiCPmQDtOv3HzVnMKr6Lox6bCxguelEinW/HqQF/ck
	 WmPP1cm85BRJznV1kA2t9Q8jmXRRLo9Od4aK/CzccsDElgpTZqgPBBZ6AprDec7rpoTWB
	 +9KceKpAxkyNRiU+9fhr0lHemzA/K+YNa03zxiP8X5dq45LFyUea1YWVzr2sOaa8+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xtyMNdFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3F3606A322;
	Fri,  4 Dec 2026 12:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xtyMNdFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8101F000C2;
	Fri,  4 Dec 2026 12:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387335;
	bh=a3OUwsDBhUsOnI8K5+0+1rr5wCDxl8kwDULiEtRhe+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xtyMNdFjGsURNCRZLJYZmK1A8bTcNvKEyHZf64wktsS5rD9W4CF65amrmxi6v6Zh/
	 RgDh2vQ/u6ah5bONo5ktLFihtf/DiFLgeT8yuiaKBr6G/bawmEBYXZawlXxUFZGXPV
	 eWoqwtgnkiLx3DDHCvejJH5ZNDfvIZnnivagXs5U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wenwen Fu <wenwfu@qti.qualcomm.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0203/1059] tracing: skip boot kprobe setup when no events were requested
Date: Fri,  4 Dec 2026 18:55:34 +0900
Message-ID: <20261204100649.538688070@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Wenwen Fu <wenwfu@qti.qualcomm.com>

[ Upstream commit 2388a673e9276de30c7e917fce50830e497d46cc ]

setup_boot_kprobe_events() calls enable_boot_kprobe_events() even when
the kprobe_event= boot parameter was not supplied. That call takes
event_mutex without any command-line probes to enable.

Asynchronous eval-map updates also hold event_mutex. A normal boot can
therefore wait in init_kprobe_trace() for this background work despite
having no boot probes to set up.

Return early when the boot-event buffer is empty. Keep the mutex
protection in trace_event_update_all() and retain setup for explicit
kprobe_event= parameters. Bootconfig handles its own probe enablement,
and the existing trace_eval_sync() still waits for background work
before init memory is freed.

Link: https://lore.kernel.org/all/20261106021457.2648231-1-wenwfu@qti.qualcomm.com/

Fixes: 970988e19eb0 ("tracing/kprobe: Add kprobe_event= boot parameter")
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_kprobe.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index a87e9eb7f37b9..4dbc2d8bc69c8 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -1913,6 +1913,9 @@ static __init void setup_boot_kprobe_events(void)
 	char *p, *cmd = kprobe_boot_events_buf;
 	int ret;
 
+	if (!kprobe_boot_events_buf[0])
+		return;
+
 	strreplace(kprobe_boot_events_buf, ',', ' ');
 
 	while (cmd && *cmd != '\0') {
-- 
2.53.0



