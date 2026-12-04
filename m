Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382570;
	b=r96j2QM9bVX2xR4GgrihkGjNba5VGsoxliyGomwOlfTjZU21lMYNuGwIaeU0UEOxpldX
	 M30GWGSJcNtgzJUMYYodXwsq90yay8ScmaAZP2BAGpmWC3A5eYo1PWq9t/wAxAeh03ybi
	 egFjbhTOkKZtP2pgD9sIRM+QTInsrxAf9wlyxjHmekYNec+UEetVPMQERFgskAvsjY778
	 Xq3ZBEJmHfShx+diVDf5kVqgdKeT7ziuzAgSsHICOcT8JhxWztGztOSZGGtTLpduIUezC
	 Uidmz18otbw8ctLVqGOZh8QkJyiTqOGjnZyiw2MYaImbw+cOxD6R3c4dc/8APzV2gPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AtrrimU2h5Q7OShFuclgbKcKPPfdGvMq0rmIRszgwsU=;
	b=JCNMkTUQ5bRb4rmyxVF6p77X5LVJX527kjcsbKfMbn+JyyuZYsq30MjJqb8xVOox72Zt
	 R1jOxS39n9eg2+DLd5uRzdbSSX/bgM4umaXf6s0lMI1k2TscPfHgFcM5eSFd/FjG3tsCq
	 V3NdVlqHhBDY1mA6BLU9ri5739qIMkEmr9KCEyXdfoBF1LtTLUhHmz8ESYUkFniAK9g7E
	 oChp9UxXIJkLvStJ9U1XWttrkA2Hi59BfmMOL4IKYEZKsU9hC4sER53C4A1scu6eOG1EJ
	 QztpWxZDPfOn7mmrR++KQdd562/bcSlCrLHPCQIxcqcOB94KJBxlxEMoH236TCU7zyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PIBoJ61W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED6B606A32C;
	Fri,  4 Dec 2026 11:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PIBoJ61W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820121F000C2;
	Fri,  4 Dec 2026 11:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382569;
	bh=AtrrimU2h5Q7OShFuclgbKcKPPfdGvMq0rmIRszgwsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PIBoJ61Wa2TVfn1FgQCSMR4qODQuvqk/lKbOG5Y1u+H2GSQ/TClv2l4XjV/3tCgqe
	 RpENXVezVwsGm4dL3FKgIuZmm/cJ9aVCSmajox4fXtoL4YRH9NOGv8dYNBMSunmMF8
	 pSD0DZagYk2MdeU3j1E1Mn+QJnKQ4xCUuKLj8xhU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Subject: [PATCH 6.18 511/703] riscv: unaligned: fix __setup handlers
Date: Fri,  4 Dec 2026 19:06:50 +0900
Message-ID: <20261204100641.390665672@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

commit 27fc871b963183d9371cc838c1a543033d91357f upstream.

Returning -EINVAL from a __setup() callback cause invalid
unaligned_scalar_speed= and unaligned_vector_speed=
values to be treated as handled. obsolete_checksetup() treats any
non-zero return value from setup_func() as success, so an unrecognized
argument is silently accepted instead of being reported as an unknown
boot option.

__setup() handlers return 0 on failure.

Fixes: aecb09e091dc ("riscv: Add parameter for skipping access speed tests")
Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Reviewed-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://patch.msgid.link/20261111-fix-riscv-unaligned-v1-1-0722514fc1e4@mobileye.com
Cc: stable@vger.kernel.org
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/riscv/kernel/unaligned_access_speed.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/riscv/kernel/unaligned_access_speed.c
+++ b/arch/riscv/kernel/unaligned_access_speed.c
@@ -409,7 +409,7 @@ static int __init set_unaligned_scalar_s
 	else if (!strcmp(str, speed_str[RISCV_HWPROBE_MISALIGNED_SCALAR_UNSUPPORTED]))
 		unaligned_scalar_speed_param = RISCV_HWPROBE_MISALIGNED_SCALAR_UNSUPPORTED;
 	else
-		return -EINVAL;
+		return 0;
 
 	return 1;
 }
@@ -424,7 +424,7 @@ static int __init set_unaligned_vector_s
 	else if (!strcmp(str, speed_str[RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED]))
 		unaligned_vector_speed_param = RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED;
 	else
-		return -EINVAL;
+		return 0;
 
 	return 1;
 }


