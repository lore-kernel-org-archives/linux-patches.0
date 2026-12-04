Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387350;
	b=0b9nioOsCt3fuTNa6pioaDJDBi7J4HpTUIihxbWlOSuGgOumibQM/8wziGeo/xzHaa3/
	 GpqVslCMgNifwTu3K2fO69QVMw2ZCdcXx41NxIGPi35hwhIppqrM5mN2VPhW5OzF2koC9
	 RpFQ3NlRE+K5uFzgsSpzkI75w7mjTCPzRCdMTEb3XWKQ8l1+1fZ5UPB5bmCvn4XCMDoCC
	 t3KVHXUrK+RFiGMBq5S6NFgcvOIZ1NG0PTG6C/Nf7yunUaidiNS7Y7GvUBul6BoBu0NRq
	 KhduYH9v0l1ZuaClSzv3XvDVcfAl7M+kKbX13pTsWKmHDS+8jO1PkjOBN64bJp1VTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAe2j4iryDTIWZyCUxfIyG4wzdf907KeLc+dzEbbAXA=;
	b=eJSiXT30hfALIYTMto6d9J+XiHaGT/yj1+nEBrQkk4OEIJf24yE6aYKvDkDtGI9OYaTZ
	 pZyq15Osul2cfpGA/l6GeVhqh/wmGs+Q7FPval17DgrMjhV04H7/Rsfj8fc2yhIbzpAEP
	 JqaTGkNF8nDZPRCIkMfhSvHyxXDP1Z6xij7owgJamM1o7jhyuKOOLLUiA9k8l5UY5BcNl
	 C0hTwnN2o+tfa0PWYKGS/a2dvDyhylWJpGmGN4ejOucHLFrtqcRoe5u7glvjVP9IA+7p2
	 uoOf9hso+cmQp1icizIELasBjaMkvR9ATspXfZ1D5c+otGHWxITi3pGQp/JqMjUoGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQEDiM3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C868606A322;
	Fri,  4 Dec 2026 12:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQEDiM3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601131F0092C;
	Fri,  4 Dec 2026 12:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387349;
	bh=wAe2j4iryDTIWZyCUxfIyG4wzdf907KeLc+dzEbbAXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rQEDiM3EI8xiq1+smEeGASyuHtunIP3pBE0p4APM3k0m2rwRyMEd8JhD6QYJNAMfh
	 ClyUI8UCX4uXBNsACTZWdpSpZq5Y5EfznAF3QK0/24z9Xy9QLx1xHdWUx8UgB9jLMq
	 qgVG6ay7Ze+H4j4hGabgwW8xJkBGA6cugxecjrTE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Christie <michael.christie@oracle.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Christian Brauner (Microsoft)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0208/1059] kernel: Make io_thread and kthread bit fields
Date: Fri,  4 Dec 2026 18:55:39 +0900
Message-ID: <20261204100649.665239079@linuxfoundation.org>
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

From: Mike Christie <michael.christie@oracle.com>

[ Upstream commit c81cc5819faf5dd77124f5086aa654482281ac37 ]

We only set args->io_thread/kthread to 0 or 1 then test if they are set,
so make them bit fields.

Signed-off-by: Mike Christie <michael.christie@oracle.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Christian Brauner (Microsoft) <brauner@kernel.org>
Stable-dep-of: cabc249e6560 ("ptrace: refuse to change the signal mask of a user worker")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/sched/task.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index 00135a8d57737..67ea05da511dc 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -24,6 +24,8 @@ struct kernel_clone_args {
 	int __user *child_tid;
 	int __user *parent_tid;
 	int exit_signal;
+	u32 kthread:1;
+	u32 io_thread:1;
 	unsigned long stack;
 	unsigned long stack_size;
 	unsigned long tls;
@@ -31,8 +33,6 @@ struct kernel_clone_args {
 	/* Number of elements in *set_tid */
 	size_t set_tid_size;
 	int cgroup;
-	int io_thread;
-	int kthread;
 	int idle;
 	int (*fn)(void *);
 	void *fn_arg;
-- 
2.53.0



