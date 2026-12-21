Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868761;
	b=rLpnzMQKYakC8KeCNJY7zbD+z6psnVsTK5CDhjzttj1enW6MSQispBvaV6mv23NOBPEL
	 T4dNFlqS9LvUnkbh4fV2LGTk0UeZ25s1PEwjhLq4zo1btz+QVe+TJMX6q1JRCf7cZmfNG
	 RxQTEMfdE1fAo0M/PVAwpoqQzRi1pH1WieC9rKUcwVRMxPxc+7SxKtfC7kW9gS37QW83r
	 TfOYrj44n3pZGgKKnRrLoyTbrPZCczE6hl/Eh4N6cWr2juR/LhWCXdfZTS7e8kmVLeOXT
	 6+w0HzMRuhder4dYZNFcovCV+26bE6tBp1Psa7vYsyKQGbozS6crdGwNOx1Q3r4FwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868761;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=roAx0Ptr8U8WdwyH/KVlcgEA5hpAnmERHd3/OPLzmm0=;
	b=mQIkFahelzVT3F9iY4EgApTb2RqhCNB+kvfscVy+auQz84fiBMCsojeLhAv/tOPLEktM
	 LJrUeE4PY74zU9VLPmwTNrnWPjwBzyqqdgO9CBhZE4fIcg9uAnTrFsxqZDtEzyr+zBtoX
	 BaqTcvlM8fsYVX4H1ZhLvzkjt02nCQeOPGJh+7ATRmmlU1cbX2PQrPJRsvWl+3SMm7DAn
	 nLZ4x3AwWujIlpCNcZ/8wbe+LjrqylID66bo94AGscQq4vgUC9WRxcvZPqBgjo7kj0Wsi
	 oEEkBAmwe1CmUNI9F3KAaS4NJVB5AoypWC9enwAkK3rXsIyOMzwmMxy0PLr5RcPdr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ZTf/j3x/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B60C606A31A;
	Mon, 21 Dec 2026 15:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZTf/j3x/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7E81F000D9;
	Mon, 21 Dec 2026 15:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868761;
	bh=roAx0Ptr8U8WdwyH/KVlcgEA5hpAnmERHd3/OPLzmm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZTf/j3x/HfvAWzbtIfnQvC1fIjKrvTzbWncVgdHmayTzF/62yOk+sH24f2BbL9qkM
	 iRNnvR7VLFCMZMNJFJfX1ODe5UmvuXV9ReZIVOohGUt+YYfBR0DYn7vQC7Wo50KL2f
	 ZqRdTSyC15xR1Zm9j5gkYWVEZqEUsNGcJ3jbepXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 081/359] tracing/syscalls: Fix the user string argument of kexec_file_load
Date: Mon, 21 Dec 2026 16:49:41 +0100
Message-ID: <20261221155107.926881408@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

commit bc0a931e0dbc577a668a14e7fa02e261e81bb42a upstream.

The cmdline pointer of kexec_file_load() is argument 3 and its length is
argument 2, but the event was set up to read argument 4 (flags) as the
pointer with argument 3 as the size. The read always faults, so the
command line is never recorded.

Cc: stable@vger.kernel.org
Fixes: 011ea0501daa ("tracing: Display some syscall arrays as strings")
Link: https://patch.msgid.link/20261213033725.29486-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_syscalls.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(stru
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif


