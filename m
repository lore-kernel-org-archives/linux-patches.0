Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868726;
	b=T2vP3IkCQy3cVkxlPrIqZXAyY8AwDyQdNdk1VpFWh5jEZ/iQA1GX0I6RqG8NBuIn1r3z
	 WRBXoOG98KZl9GT9UcLpDGUsWGIjlwIbj9ltOV564Bnfk/yvd4xDW9YVsTWbQx6wvnUl6
	 bkjCgwBptpaxoMdo+1z2xtgpx9H3eTNohdYtejUtKaPYh4tJhY4qTz5ezPOA8yhYfSmvf
	 qy2lhDuT3KlhTBbrCDM3YcylI+6Lsd0ba9PNcQ1v93qEzl57I70tg3fAsq5AjShR5KWBT
	 AgxxDzc5cPmrjs0N6dtPKN6WahA8l2RYRRKGB3nYpnIRSxYyZ4Otdteuib/EysRKClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5WunXlIduhjkEKn2WrWJWD/EzZpQSqOu6xYW2USwxBI=;
	b=EhzH76naSJQ2cYop0cLSox987sBk1/tbyFpiBOVR8ug2nZcinycX3KF5rhM0NAw3cekW
	 F9xA3135F5hgWfFssUnAXyGBNi623CSJVFRkojCHGV7IhVNh3aP97NqriiA7EQq98t91P
	 0zQRvu8zPnhIQ2Vj5UgY1mJH+tUNUtMp9yX0L/BrPsP/N+lbkV3Cxd1J4iiP1jrVUyEbI
	 Y3gDx+YzbnhWuJC6DiD9qeSS9WkKgVmVimGAH7HByDPrHNBsAiK4f/gEi1ZBSp6jaA0cZ
	 P3GW9aA9dUn2jVPOIiZtyBsEqCQ3zwThCzRp6H8PlFuM4ZVFNb4MZV+/0ZYc7OuHXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pEHhSqlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5897B606A31A;
	Mon, 21 Dec 2026 15:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pEHhSqlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5941F000D9;
	Mon, 21 Dec 2026 15:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868726;
	bh=5WunXlIduhjkEKn2WrWJWD/EzZpQSqOu6xYW2USwxBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pEHhSqlACeB5n7vvABlmRNot30uszgjYwnqJBxhMMea8514YFdc9YSqreIVAhJyaE
	 iPpqiezGjxgKZh9zhjIQNr8DRufJNW6niJN76LP+GgggowdqRn7QtGlT07QGXQ56UU
	 yO6i8KeO94hre6MukVlDKJy7Wxb2kaXr2fO0QzZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 7.3 111/359] s390/probes: Blacklist functions to avoid recursion
Date: Mon, 21 Dec 2026 16:50:11 +0100
Message-ID: <20261221155108.645523453@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Sven Schnelle <svens@linux.ibm.com>

commit 5e50f9d9b004c8b20bf62edd92bda015fbe14258 upstream.

Add NOKPROBE_SYMBOL() to probe_get_fixup_type() and
probe_is_insn_relative_long() as they are called by kprobes
itself.

Fixes: 975fab17399a ("s390/uprobes: common library for kprobes and uprobes")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/lib/probes.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -114,6 +114,7 @@ int probe_get_fixup_type(u16 *insn)
 	}
 	return fixup;
 }
+NOKPROBE_SYMBOL(probe_get_fixup_type);
 
 int probe_is_insn_relative_long(u16 *insn)
 {
@@ -159,3 +160,4 @@ int probe_is_insn_relative_long(u16 *ins
 	}
 	return false;
 }
+NOKPROBE_SYMBOL(probe_is_insn_relative_long);


