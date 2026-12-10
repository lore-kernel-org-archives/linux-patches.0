Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914959;
	b=LkUQiuhpeUW2ZIhflLB/VgkiyyyVwP35GNhRuL1gpFYNMpKg4c09A2IA58M44AK8LD/2
	 y/g1iR6duqUBmL10O3JnWqL1fOcKgVbkypmiQI0xqE25CUnEQdshvX8rZUMAaIwa6k/M6
	 2WZMm0Kmk0cqF9EhtDElVAPDrwnGnrTP/x6PSkU3t8llEry7OJeAOKWIOS0JBSTXW+k6D
	 9ARTSpuPdfPmc6s1BNYy2E3T5tY09imyDgOSyIj/aLAlFIFoSKenxMmg1I6JvA2nmriwI
	 ZS6IhO8X+qCkgcLN+KV4WRAsTO9t4qIaYcVSG8yuR4I9Bx+NsdfdWi37MkVXQkLfZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+HOVuosHxrHD5MIle54Aw/t+evA7tliBIahhTptQONQ=;
	b=gx3zpYD0cZpuqq0PWUbWfeB4g4N8QTQ/SDd4rHOidUg3frPhdBjgKWVu39xO54XomHGh
	 Cp417Z6Zw0kJZs2TjDa3uSDwluo7+IIV6xctr43ZydO+BkN3VpJHtF6Gx7fcLuLsk0L/a
	 b4qLk5rKnpnY5DsVsy96iX1lMsXE5lA7V1ewuyXovy32hHdgVG2oTHkqvNNZ9yGsKrg+J
	 GLN+6VsZ40vHbsXdoFfCaIl5lhvk8of22Df5G8MLP/h7V2S0JtfLyhB1z8QV7KXr8s7/Q
	 LzeN7f2bJB1X/yc3mfihiM/egIUd5odZmstLMkERDHFzjmxJwLguskVDUXgeBZl5CEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VoENEVvz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788F8606A327;
	Thu, 10 Dec 2026 15:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VoENEVvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0C31F00936;
	Thu, 10 Dec 2026 15:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914959;
	bh=+HOVuosHxrHD5MIle54Aw/t+evA7tliBIahhTptQONQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VoENEVvzWgNqbnye1j6/SuMiyFGlvJcxAG1kXRcirV83n6CWiKkGX7A5ZumB/CS+S
	 j8nfV8I1bkW6qAhWcs8FkOXA84l/9fy+1Mou8ZJ0vnEr0sZHC0lKe4xKM9gF0sH1sf
	 BnLmPoeJb/2LhGf/UUbxc1JjSw8/N0768wFTjVT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marco Elver <elver@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 453/592] bpf: Remove bpf_probe_write_user() warning message
Date: Thu, 10 Dec 2026 14:38:44 +0100
Message-ID: <20261210134043.746103715@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Marco Elver <elver@google.com>

[ Upstream commit b28573ebfabeca24757e121566bd143a68097030 ]

The warning message for bpf_probe_write_user() was introduced in
96ae52279594 ("bpf: Add bpf_probe_write_user BPF helper to be called in
tracers"), with the following in the commit message:

    Given this feature is meant for experiments, and it has a risk of
    crashing the system, and running programs, we print a warning on
    when a proglet that attempts to use this helper is installed,
    along with the pid and process name.

After 8 years since 96ae52279594, bpf_probe_write_user() has found
successful applications beyond experiments [1, 2], with no other good
alternatives. Despite its intended purpose for "experiments", that
doesn't stop Hyrum's law, and there are likely many more users depending
on this helper: "[..] it does not matter what you promise [..] all
observable behaviors of your system will be depended on by somebody."

The ominous "helper that may corrupt user memory!" has offered no real
benefit, and has been found to lead to confusion where the system
administrator is loading programs with valid use cases.

As such, remove the warning message.

Link: https://lore.kernel.org/lkml/20240404190146.1898103-1-elver@google.com/ [1]
Link: https://lore.kernel.org/r/lkml/CAAn3qOUMD81-vxLLfep0H6rRd74ho2VaekdL4HjKq+Y1t9KdXQ@mail.gmail.com/ [2]
Link: https://lore.kernel.org/all/CAEf4Bzb4D_=zuJrg3PawMOW3KqF8JvJm9SwF81_XHR2+u5hkUg@mail.gmail.com/
Signed-off-by: Marco Elver <elver@google.com>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Acked-by: Daniel Borkmann <daniel@iogearbox.net>
Link: https://lore.kernel.org/r/20241129090040.2690691-1-elver@google.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Stable-dep-of: 419c69483a62 ("bpf: Limit reads of variables of the kernel")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index cc6a8862adc75..c2796419086d2 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -364,9 +364,6 @@ static const struct bpf_func_proto *bpf_get_probe_write_proto(void)
 	if (!capable(CAP_SYS_ADMIN))
 		return NULL;
 
-	pr_warn_ratelimited("%s[%d] is installing a program with bpf_probe_write_user helper that may corrupt user memory!",
-			    current->comm, task_pid_nr(current));
-
 	return &bpf_probe_write_user_proto;
 }
 
-- 
2.53.0



