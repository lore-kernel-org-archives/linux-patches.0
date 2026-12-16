Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440257;
	b=TzuhmJTo7Wo3K7r5mMlkhC8td9TaQs/Q/oaZiBOUbDSkeqJT0be2PD5tYGNfIiJuhcEK
	 n7rWVWfetSk1LEzfUe5thA3fo6Dr/2qCXplNu7gtxh38pB6d2oyVDx9FUpoCFK52qvbNx
	 w0yTmYHwyivYD0Xto3xfThKuXiCmYtR4w2Ho4o3gFUiHaxvf7d3iSjPWAfg6vpm6hwEYx
	 l+uG+mMKtL+nhAFgSNbSZfKhH8owVExnprqgQumg8jGZjyDFDQNdXSbnfepw6/LKZzkbS
	 ebz+dHOeQwoNY3/C0MbA5sivzns/E//fyABywLk3pgl49yqfnEFiXLBiTLauah0Db6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HFPJ4Mrb32vjjb409Txn2xVAPgYIR6+DZ5y5yQmrPCo=;
	b=M0ZKinCctrYAbuLjE+u5Fro9Md6Z02PQn02qY7uB2ErhFkTL5FxYaw4Oy4wNVBmZAQ/g
	 He2l1Go4ROXmVfjb9UoOm/+MbPJLGGKdoKcFKFsFq/xG4POncPMTyzHxLbkRnGXPRG6N8
	 7xm6knDmQ4cO3WvzeL8ND0Wnx9OUaeoxmIpXg7AKHhcsNXevX/fD6cBImHN9ynd/wYWEj
	 5knfwOcqjdVHQIUnk6dlIIE+B/2WznDdsnxeDqR3CDsqNvmv6Nu5+Mcpof6oG36CvNS+A
	 hgi40B9ud4rzbvu4q39yeD9QX6JD9cw37NlBSy7e3wwWuUQMPnyIcE7H+g7eZkFtNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ETCd8kg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514F8606A321;
	Wed, 16 Dec 2026 16:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ETCd8kg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65631F00936;
	Wed, 16 Dec 2026 16:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440257;
	bh=HFPJ4Mrb32vjjb409Txn2xVAPgYIR6+DZ5y5yQmrPCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ETCd8kg6O1bHxNwJ8/tfijQW+9ik/byxjyO8RNaAtcPozM6o9S4AbwO87YyogdVGT
	 b2zmpVO4pwSxZDkayyEwcQ7eYbojnd6Hjll5FdDsAN9apg+cNUhdKbi6PsJ/MZNtod
	 /V0iasvt2keB0RAEHd//hVXmYo48yVGm3A31gHJg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Markus Schneider-Pargmann (The Capable Hub)" <msp@baylibre.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 963/986] tracing: fprobe: Remove __packed from generic __fprobe_header
Date: Wed, 16 Dec 2026 15:53:42 +0100
Message-ID: <20261216145352.073745175@linuxfoundation.org>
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

From: "Markus Schneider-Pargmann (The Capable Hub)" <msp@baylibre.com>

[ Upstream commit b20c8177092f3ff4804e0271e3fd338d34e09097 ]

fp pointer and unsigned long have the same size on all relevant
architectures that build Linux. Furthermore this struct is only used in
architectures that do not set ARCH_DEFINE_ENCODE_FPROBE_HEADER which is
set only for 64bit architectures (apart from LoongArch).

Both fields are aligned on these architectures so the struct with
__packed and without it are the same.

Remove the __packed as it is unnecessary.

[Masami: Removed Fixes tag because this is not fixing any problem.]

Link: https://lore.kernel.org/all/20260428-topic-fprobe-packed-v7-1-v1-1-9abc9b866b4c@baylibre.com/

Signed-off-by: Markus Schneider-Pargmann (The Capable Hub) <msp@baylibre.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/fprobe.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -185,7 +185,7 @@ static inline void read_fprobe_header(un
 struct __fprobe_header {
 	struct fprobe *fp;
 	unsigned long size_words;
-} __packed;
+};
 
 #define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(struct __fprobe_header))
 


