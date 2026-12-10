Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910257;
	b=fu5jRYbhplaZ2QyvI90O8EYVNXV4LN1z8LNPO4F21Wu6Ph/dRkya7v71ZMGiVHSh1HKn
	 yzD3loiR8vdVk6LPBAQV7tQz5owXDZAIGd5eb0+OYdwJJZDIrsx9wf1877LjW3D8FKiO5
	 uYMsQWcJQFo19vamOpUZ2aIq5kSs32CbD4O4HusceLY9+PGylBX5MfKKaOaxXpi7uAtgl
	 tQvrnow/5KLLU+K0isfKPC88ZNrib7/ohb7YEBaEuPs97vamW7qyfcitZcca4CD6AIGan
	 A+WvPD9lPU8EQFPIzDpH71z0jqxzSoidHJJ7Hmicuo30Pc2iBcHI+j+eBHeufvFqMDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GdAVfRClKh7ptSUxvcRQR7F8bOuQBd2Rg+twcNGVFCA=;
	b=4FVi/L6DQAut01Wtfsm1EcYTVQWI+USvaaXhn1DzI9hkCGTNaZJB2T2nO4WUrrWqMI8n
	 aNas5kPRUKXhEQiTSz2dI9CcW8ne4HBJAWJfNqW2cCsV/BIV5j1DMTil6mQjVs3kVm8h7
	 RiAgLP9O+KGAi1e/TedMVJ3BqhPEsE4mPFgOPrbH1Vo0eSzjymmshF/fU2YYOdIdJ2Won
	 IXBZfkI2sPtzu37btkzNRfC0wolf4ZPmiKRyU875tFhcsFXvL9Y3WcGtGGHuqjyhUTqwd
	 sIDnrlJmnPRRGz41BSLupn6LPkK9TRIKQibBudrJ6UQbhFf9nFJ6R2cfso3aaPWwZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tV1zP4jw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ABB606A31A;
	Thu, 10 Dec 2026 13:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tV1zP4jw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F631F00A04;
	Thu, 10 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910256;
	bh=GdAVfRClKh7ptSUxvcRQR7F8bOuQBd2Rg+twcNGVFCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tV1zP4jwd0/wdrbU1f0UQeY1Xc9FMVF5slDV7/Eft06rghZewLtzX/nkXGJAARNBA
	 EqNVzSZv+3x9XMhHY14bTBrWxwTTb4s8afjSMW0OPmUmiCtR5LHCOk+RqsVvtqa9OX
	 vMd484DwC1ADe1wBTHARmDm6Xq1O09RTedVKFtuI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 049/509] tools/bootconfig: Reject short reads of configuration data
Date: Thu, 10 Dec 2026 14:33:16 +0100
Message-ID: <20261210134024.590558541@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

commit a33ffa8462808547aef24ca557451411d4ce2efc upstream.

load_xbc_fd() places the terminator at the requested size even when
read() returns less. Its initrd caller then computes a checksum over
bytes that were never read, while the plain file callers can parse a
partial configuration. Reject a short read and release the allocated
buffer on both read failure paths.

Link: https://lore.kernel.org/all/20261120061912.98156-1-zhujun2@cmss.chinamobile.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/bootconfig/main.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -163,8 +163,12 @@ static int load_xbc_fd(int fd, char **bu
 		return -ENOMEM;
 
 	ret = read(fd, *buf, size);
-	if (ret < 0)
-		return -errno;
+	if (ret != size) {
+		ret = ret < 0 ? -errno : -EIO;
+		free(*buf);
+		*buf = NULL;
+		return ret;
+	}
 	(*buf)[size] = '\0';
 
 	return ret;


