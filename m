Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440954;
	b=a2jfDaJOpxXZDN1fmziRtPCy3uqcogDEv3QjD1i9eCKzPnoJriGRjuqNywg5IDtcN0vM
	 inCOoCPS4HQ8A+LLg9YMXWAWR0VbdTdNTCrXUOuXXxhiq+SVOOr6iKZkouXxiVjEHxYum
	 FPVcY6kpHNEyLvspk+DAAmW+wPDSB+iyuVGmYPC0N32XJQlaJmQ8noyVruCID8/1fbRPT
	 6c7cReUGixHQ0IkU+VsrNSbLujX3ToW3sTfHQ/0KhHPhLTYjBVjQIauBh+A2DWHD56GZY
	 12jyDJnbDmU9RxYijaeb1Dj+K/C9z/CJPLduNv1qHeIVj52bG09C2CcvwzUbpeUAEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zg/Ngykpr28Rqhd7WMDHw8sOd6qfyHdZLu+Wth/wkz0=;
	b=nOrxJrT1kjnsYnY8h5n1MMJ7V0ap/3sn5uHTo9tfHGHTk0F7NlJnzP5EQzRBnjjrn1x2
	 /XVc1kha+45EF7HXRV7U71Y/L9zxauVLeNQDmn+AmZRdUMp8sZ3oeb6O6skugQXxLRbM7
	 Ro9KPipK4OXP3NfIyxBPLXiIVrveG2xq0Vt/JaWVGcS7kWFcS750PfN7AdcgP5IPVhuNs
	 CpD3MFJypYiuhK6/y2rzHHWcFT1hYpuU4ZOLG4+2zzePzQxa8Qa6r99udOcSAL5dbxUJB
	 b/hu6xVS0lQPMJqZm+hzMWUk6Lx7/gsvN6wtyz2VE7yVAYS3Bbjgms2gnvWs9O/3T0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SXngU1QL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910B4606A32E;
	Wed, 16 Dec 2026 17:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SXngU1QL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B508E1F00936;
	Wed, 16 Dec 2026 17:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440954;
	bh=Zg/Ngykpr28Rqhd7WMDHw8sOd6qfyHdZLu+Wth/wkz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SXngU1QL57c0IAJqxDmx64qbpbr0IFwCFpxs82o57wkf2ydgTExscyeZuRySVtmwH
	 7C7JB4pxfYHvyxxSQQKAulPEkEVT0rglPU15jYcwwppUGJG4X+cbdV9ElxLr/EbM7e
	 aMgcPKn8pJCyI2NKaP1wRw6dchhH1oOTaZDlPiDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Uros Bizjak <ubizjak@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Hao Luo <haoluo@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 251/747] bpf: Include <linux/prandom.h> instead of <linux/random.h>
Date: Wed, 16 Dec 2026 15:45:21 +0100
Message-ID: <20261216145312.645935216@linuxfoundation.org>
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

From: Uros Bizjak <ubizjak@gmail.com>

[ Upstream commit aaedc2ff9785be2a995b3258995a12dc272c71ce ]

Substitute the inclusion of <linux/random.h> header with
<linux/prandom.h> to allow the removal of legacy inclusion
of <linux/prandom.h> from <linux/random.h>.

Signed-off-by: Uros Bizjak <ubizjak@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: John Fastabend <john.fastabend@gmail.com>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Martin KaFai Lau <martin.lau@linux.dev>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Song Liu <song@kernel.org>
Cc: Yonghong Song <yonghong.song@linux.dev>
Cc: KP Singh <kpsingh@kernel.org>
Cc: Stanislav Fomichev <sdf@fomichev.me>
Cc: Hao Luo <haoluo@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
Stable-dep-of: bd59a5866389 ("bpf: Use dedicated workqueue for freeing BPF programs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index f51f5fb88f93d..c54ecf2d2b477 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -21,7 +21,7 @@
 #include <linux/filter.h>
 #include <linux/skbuff.h>
 #include <linux/vmalloc.h>
-#include <linux/random.h>
+#include <linux/prandom.h>
 #include <linux/bpf.h>
 #include <linux/btf.h>
 #include <linux/objtool.h>
-- 
2.53.0



