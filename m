Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014857;
	b=Lulwt6Py8AelVmLQFpghMzdqaUkTMOY8bWHtMrPjJ4bg3NrbMZRfodl+zMu4SYD9CpJw
	 VCn8eXL6/X+onof01++FCvPJwuCmBinhlhoquLP5x0SMe1ZgVeK/d3dDRTNfQ+/bZ9qzh
	 f2nSfU6sjlfTZSFIwBT86aNgoftOWlVoDukaa9itkUOSfRbTpH5GH0sDva+kfZOSQtYkR
	 EDwWvGv4W2iQqiZPId+jZXG3rWY99SuTRo8HuJEgxJwl3+rltaeRvP4z6VW+1pwPHI4tZ
	 J6H6SJDAiii9OzepHgPfNZM54U5cR2iRDtQDmkt2SzkVtJB2LnWwfEExZfGgkAt33SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014857;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=puwYoXDmWozab3dbWsYcMiewEQoRmzPC6zxQ6iu9juw=;
	b=ICT0yhmM6+NjFrmPuoenHcvRjLJVpJZI2hbZId5Kya8uxbD21OmpH3NxeST51qi6Txoh
	 Z+O0sd2lVt8+ElVmS7tgaMgmjuvVfPG+vKveKoYAusZjfGPb3e5FrCnjgoeDlkHWX3CwB
	 GdOxU1SXflOlgUuapf2YSNju2HsJINwWchUFpoMNWQxG12Y9dWw7z+CDo7hhwVt3ASVxG
	 zzLJBt3ebV1KIryVi/NRP+irPrqyclEnEcNqykKjQefoFqrZC6d/UBFU/W75vyzfVfO3q
	 6Cz2bT9L6qCRauMnsJn+zPfxGF3aYRjdmXl822VLKkbGKA6PgbVHitqkT13KGHDHzIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fUSFSCMA;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=dEXAVBIz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F939606A31A;
	Fri, 11 Dec 2026 18:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F939606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fUSFSCMA;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=dEXAVBIz
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHtXfY560217;
	Fri, 11 Dec 2026 18:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=puwYoXDmWozab3db
	WsYcMiewEQoRmzPC6zxQ6iu9juw=; b=fUSFSCMA48HiKGwXFODfACzeOD0wEiC/
	Fy5tKGSOobvVJrVNeVmAI7+qakSVvwXqLf1c13R/Z77M084u8ZYtHGpwZlv8YC2l
	UujndvrqVsFMgMFXF7LBLtCEKW6iKnAKQtxzfORNxowR5Po0G/Qwxyz5Gx+LU8UO
	y2O1s3yLkRCGMDPZBLuRBZiU3+M4LOdn0iFI3z9AZ21D/ou7FnmJpWA5Qtwn+zD4
	bFY1s5+ASe0uZbg3QOsVQenqhi6qdLVcIk9UQMCN0/8WMVTtBtEtrg7ta1zDBbyq
	Kg76lWLusduzvT5+5RPUGjU3hLhIOPXaMvEKqN/cYRQOAdb2CEIbqQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jca7r2ryu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:47:04 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBIMd9X124299;
	Fri, 11 Dec 2026 18:47:03 GMT
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012051.outbound.protection.outlook.com [52.101.43.51])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jgpd30nu3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 18:47:03 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OvVdSuGot9+jLd6Xl1pl5aSxlLik3Lnknu57ZDfBDos6sW3NysoAB2CI04h8EBDbZQMGMEMolldP45nf3si6qMhLmr3hITrMK/9RNLslce/egz+hQUvIAfzyA17XsKqjIfVncqY/X88M1ZRBTEvtWKQiuaM6nkeE698yAyEQ+qAhsLiKO/Zr/KUnMb1y1fZXXqNAaoGjZsgNa6xHVL82yxuMi4wofK6OoR7LneAyO1D8SinYq5RgKVdycRcqcwSJHH84rgNLrPbcr7eM25LU4rLkLtr/DXDUQ8mvYtMBCoL9UNUUsM1i0cfK/W5Fe3PX+ifQEPwn6yZNT1R3vm3Sbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=puwYoXDmWozab3dbWsYcMiewEQoRmzPC6zxQ6iu9juw=;
 b=bnfH0vLCClxCRKbzsY9UH0w8dy4nbytJf1txTbd8s1b6JpXYk45wY4f6ACTATce04D+9yR0SuzBykFJxF5vgsEzcodoAngMBx/lhDIkkoZElGWol4w5u9nEARyjbOx9PcW/S2fcQmZDPMdguU3a7SpZULV5oONeywT6UPOIuuVJGCPjxxXbsdumC1A9SEQnkhpCtKHg9HQI/R8gtCubCu5yxR2iYEAJzNZN3ACJeBlM2+Fmhgp+fMwe4FK6/JycoaEoQR8XjCk+8z6OPcBd3bo+zZSbb4FGdIfltFlMTQ1yeTfGyZEiVm+9v+fynwvlmLEI7hM5TrAp8VniwsmK5Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=puwYoXDmWozab3dbWsYcMiewEQoRmzPC6zxQ6iu9juw=;
 b=dEXAVBIz9AwtS2R5x/K7igK+I76XdqN2/mrdhurSotJZeieavWacw6atux6ndEdjhgFMn0ngDZHVIPGlRcAzgNvmNi0nxOojdB0GWStbt8w8KXPInabdDKevXYHNjHolSxSMJFUg+Lxa1TlG5h0WNYtL2yUsOqKBGLbLrsqkMQ8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by PH8PR10MB997767.namprd10.prod.outlook.com (2603:10b6:510:39f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 18:46:59 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 18:46:59 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alan Maguire <almagui@kernel.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Omar Sandoval <osandov@osandov.com>, Petr Pavlu <petr.pavlu@suse.com>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH] bpf: rename BTF ".inline" to ".extra"
Date: Fri, 11 Dec 2026 10:46:55 -0800
Message-ID: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7PR10CA0020.namprd10.prod.outlook.com
 (2603:10b6:510:23d::18) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|PH8PR10MB997767:EE_
X-MS-Office365-Filtering-Correlation-Id: c9733883-1cad-43e3-81fe-08df57b7233d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|6133799003|261009221227099003|261021130227099003|261021133027099003|261021123027099003|261009223027099003|3023799007|261021135927099003|261021121427099003|18002099003|260925022911599003|56012099006|260925021911599003|260925021311599003|261102123227099003|261102130727099003|261022113327099003|261026140227099003|261026135527099003|261028144727099003|261026130827099003|261022105027099003|261022115727099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ctH9gNjQsKHg/fNs7n74kcjzPvTHZfuHeniLDEzvO+TA364AX1J/nOq5nDMkjMioTmnHJoWiAD0kwcTqFd/erG1MN3RwCJS8ronN7r2CIuUfA/9ETBMoEhfpv6//i+A5+KuUFbB8ZGMqCxvTDBxuezu2S9ViFl7+bdZ0m0c721VQBIFpooAmBTm9zjTD9lFjT4FCESymkEVuvqcwwFICC1N7vu6GE6nAw4EwXAh/pnh6AYf1wx4AwwCfcDmGEXyv0zM754IwsriPpiTmek026B0Wf7W1LWvV0pjUk/wAPJG6v/6NM1Cz5fM8Us4KSz4ENUM4GJNS2Td1e74Rquzut45XBgPG1TeSBiyVZ9aJcCX2HogIe9cpUyTWlidbt3IYXSxI+ipghWVKx6pWeui33HdLrPFk0L4pOb6SVjaHVQ9Cvn7vy19QxHBDwAho/4BgwyJNzAfNheuBzuz4pElG+zapXzTC36kNk0+R821+mDnAwrB1CnUMHTJDWpBmoME+Pm4n6yFv0LTfnW3EQAcELRseqTvsbMLItnAv+McZ3yQWiZQKJc91jgZgIz0unz8Zp8X0E9m9Zw2c9+L/sY4QamCoA/sskBD3Fp6YyvIKb+jgbDV1tkjxh+2CvlUPb+aI
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(6133799003)(261009221227099003)(261021130227099003)(261021133027099003)(261021123027099003)(261009223027099003)(3023799007)(261021135927099003)(261021121427099003)(18002099003)(260925022911599003)(56012099006)(260925021911599003)(260925021311599003)(261102123227099003)(261102130727099003)(261022113327099003)(261026140227099003)(261026135527099003)(261028144727099003)(261026130827099003)(261022105027099003)(261022115727099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zVYrclvjmldxIFnJGbGiaiN9Sk5pYY2cz//92UhrQPy+V7D9m6GN8MKwytcB?=
 =?us-ascii?Q?J6qbVVVihq9+pSkmovgfR+EPoLM8s9WOjEaZi/eDcKrPgE3YmouxrGuUQJbl?=
 =?us-ascii?Q?ll+6+w2UdsP+b6aZpumk0+kZOTXB9NxIzl1xcZtyP5JMd4tKdOqMdASx8iJx?=
 =?us-ascii?Q?8zGcq53oQVQLL5neRFvinfZHVaCp4v1dRnoOg3zZrxF5XPmTOA4SsT3uIj+p?=
 =?us-ascii?Q?d6xAzvNqxevqosA4w4LM8LVFgjfREq8c6iOdXgSPw9G0fbFfrGIqOl+urj70?=
 =?us-ascii?Q?AprwcqsuTyZUMWM4/Yvr19WE7PboJNVul45yLLVVPUNzfvd+eIkBMgnsnmKM?=
 =?us-ascii?Q?wmszKilhfo91snkujG8RAma0Kkj37PJsiSW/eczi5mWGFnu1NvEd1HtcL3fd?=
 =?us-ascii?Q?afcaWAPmDonrmcWMRgj5MPITTkz+vyQtsxbg+2rBD8BIe8QsmHOBUTyvauqg?=
 =?us-ascii?Q?LKeKVF9Mvr+fFmnBMd8iRLNAgaqytYy3ft+qnXIQS74SOf58gaWjQnRXTR73?=
 =?us-ascii?Q?Q3qEkEN8jkxDt2Hk7vABgnn+Teyc9S+85nx934Goft2ctqWfUg31oDR37db5?=
 =?us-ascii?Q?kH2J7XZKt2RyzpSHfF0xgIuaIlfcRGKBHikRAsVKaTHqjCzkAQpLWQVu6dmG?=
 =?us-ascii?Q?/E5c8KFffR/0XRgW3B/d4XgqmhA38Lj+QdVvzHhFDepTx5t6VcljGmdS0olG?=
 =?us-ascii?Q?If8mYlTIjBjJGSBVz9WiUD6gQkqDC+w2b6Mxb6AKgvjxn0B9KXdlAHRXh0Am?=
 =?us-ascii?Q?N+d+zWuvarm/NcvVvKO39tO8/FLqH9ZitrOE6nj7cJsaUEEicwf+3XOU+Osy?=
 =?us-ascii?Q?dZUimU/Jllj/c7dqUuhgHjhM5ya9NS1AVjUBNXkDZMhgefM0+571mTdpjyNy?=
 =?us-ascii?Q?YyfVWO36xzodIFpdOodTn6y5GorQyvy/ux6ugZNME2G7+esD2YVEJc30iS0e?=
 =?us-ascii?Q?x5irH4vEVfSp8SxA+mkx/l0PjcSWWzTm/Xo/DU+HvDh4x0Tb/EAnbMt8mjKA?=
 =?us-ascii?Q?vEXfamTy/AjzBG68Oa9B4J4gnG6AffpRjvHaOjCge4blBTFSuvq5s/DpkRkh?=
 =?us-ascii?Q?fNaMM2r3UrgFMCIdnQxSxSfRjji1ExYtPLqr+ZtawyymMOm5c7NhzSoUmO0J?=
 =?us-ascii?Q?38riHad7gEhnRZl5zwMaa4USDapwpNhy7kTgx07R5iYuU5KQgWkbp/7HTK8J?=
 =?us-ascii?Q?uW/tcWFQLJp4rNP4U+zDmjmTKAu1xngnl1Hld+d8pija3Z3R6BL14q+WtU6h?=
 =?us-ascii?Q?mytx2F/oo++mOwyhzOOpxK/84O90nDtxIbHUgorvod6mTp16qC6uyTTj7ZXK?=
 =?us-ascii?Q?eF7zuMCs6pDRcMQ2MyKYo4rHyJKia2Dekw1PcxceqLSAMP6569kr7oU19Pq7?=
 =?us-ascii?Q?OwWiFcFAoJd+Krbli9PbnyrIaKuKlpLwjRYS6MFsnGDu80xk1qSxiMcvIMT6?=
 =?us-ascii?Q?LpF+EFHHC2S1Jsdi2VouCvMDYbJQmeYcPABJ2K7D2OlySARznLCWbo8DY1/9?=
 =?us-ascii?Q?5u1q0EQJ3OYnBbgLpKVfHBzOVv3IcYyrrStEl7GEed/SpB8wxDaJqnAWnuJ7?=
 =?us-ascii?Q?l+14VPnFNc/DyGmUHoAJb3ARfVcqtJluASklcJMmH5yBWEEkQ0Z89Z9TEcDs?=
 =?us-ascii?Q?PE0Rm2F71oj/CazpFqK4vtly4dC8knY/hxUfbtaU1hroco3NXyJVKil06BjI?=
 =?us-ascii?Q?tjlbKy+ztg+M+sKkcrhP6qjWkMgqBfhn5I9jqqWXO9ykImRUPqZpkUbpRvd/?=
 =?us-ascii?Q?0XsGflfnVoBJqd+1Hky7NZ6eSpC8y5g=3D?=
X-Exchange-RoutingPolicyChecked:
	Pgo0gfngaTfjV6AeGk8ryfM+giXbO0hGlzs3fskQn28zS23XzjJrLcXnSgFrIPKujBkofmOAFItXVsm6dExJVD5cL4im7wegjGyMahv/wsTxvYxoyFVrSVqYB7YemSZyVcrz9GsBP5guLyB9WN9uczcCo305q+NXjlKpLRO9zxcz8HEn+30bCZrt4Ge6/vV1LFhFrV6JkYOFY4XFdgkHL4Govtx5z+2zqCDwJ2CFnxyGKy5QfMOPGLVeJWZZkxWwuTRxwuVwysr7TGlIJIO26/MD+PZas9GZURPUMKipFn4fmvUDrz8qpz3p9wWHNUYOZDHhsiCC1f1Rd15KPSDKVg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WWblxO0yA0Ib23UDK7uSxGSFFDspk7vq0rniKpcONDrtd6ibs/7oKpqHZu3vI0MHfema+72P577F910oXXhJXH8xWq7zl0+z8dl+rMVtcWjyIh+U+iWFJ306MP1eGRpKFgjc/V5D03vWe9HUHbe0VfOVgOwYWrSnZDDXSb2H/7cV0CEJzYXQS4Aw3MLk1SkqAR7HzquLPlcMrmnKI4gL7co28d+FECn1ThZQRN0DNWa81d7QyDKECUE4KEgSOyR48opiJS0ytDhLrnFTkn6AYCT6Elcr5Yro9xJ6nCqASM/rM4XIfAyuAI39TtqlbS/U9q7WMjuU2Djv3RU3S7OvPAdAdeiEP0+3xkyJuyjXzYzrsgxnJjD1VLIQZtQHJqatbPNDHNIbvoFr8cySOrchMps9EpdyoEVfqKOSHfxsMXsvweFS1ZeGJJOkA5SHa/ar0VLPzZukOhqOIfltr6dm2GCi7sT+cKsLgld/sjMl4GKj5wxm47AzcVdxcI/1tB/qTax49Zj0CS19YA12YYi1xtgwAWns9eCzfsSJ+8UtA+3cSXHWzQkhPJkmntUyq3I9awAlRDhX+HgjSdzLPv3HP8XdKwaPll5G6JKK9vTgHRo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9733883-1cad-43e3-81fe-08df57b7233d
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:46:59.6008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L70plfEnBiQj+0wTAxp8SHO9slj9ctJQNm0o1Xfz5w8YyM9NLDG6dJjBERmmyImwWC8gCAKsEnOlhhbaduNrVeREsfJn5LSmd7Zofygt4Ek=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB997767
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 phishscore=0
 mlxlogscore=999 mlxscore=0 spamscore=0 malwarescore=0 classifier=spam
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110074
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX0v1L026fTKTs
 cX7yqOPyDF3Ss4VvjHZ2YkkyHumY98mr9lHko2Uu3UApam/028MhU+rkIyYBa8GmLFoKaPGOLk6
 fMiJZu+yDK09PPBdgBzWlolOWVtWSlgc9hmuNpkGPGkguRJHKJA8eAAOvvb+pCj2mO8TEEo9akv
 GWDOj9Ygo5cUOqrLL0XJmqIHtEXoiGxxRajySaMdXwNdRfxC6TZjhvbedjF4pS8fbH5DTRuwB4z
 bLgv/vPspNwk2Lz4XKj4mTK6O6SihN57OVRZJGDPqEjIY7ipgGchbMlecpjYocS7xbP+8xnHTEd
 dRKwtWujcq7KnWhZwrOnBOlXisKv8CnlvuoH/eTD2SRWUT+qpxbELtevh3QN1YX9oXVQYGXOw9y
 2RnX/grhDwhzjPqkxndtJmD7NSlsLRtF79s4lXEYWS9+gwirVS8o/1xhi35YuW716mGmWODgpnn
 l4+XLQmNv+GaH8qMfrA==
X-Proofpoint-ORIG-GUID: 74MlenY8rBsiTcN914l88XK33L9ezfRx
X-Authority-Analysis: v=2.4 cv=V6zoQuni c=1 sm=1 tr=0 ts=6b1c4528 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=vf6d56kGdS1wk2tfiDMA:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX5SiYwNEYIZ+L
 dWdBsyczLhZHc0DF0XP5qKH7uB9i+EEShmsGI1lmdlc9RqFhzgjI2fON82d3UqG+24gP9N7VXpo
 aCBynaGz88j7aiZuIL3ieMtpKrnUH3Mdr6xu8amm1Gtlq9U8OH9N
X-Proofpoint-GUID: 74MlenY8rBsiTcN914l88XK33L9ezfRx

The ".inline" BTF may soon contain more data than just inline function
call sites. To reflect this, adjust the component naming to use "extra"
rather than "inline". This means:

 * The ELF section becomes .BTF.extra
 * The kernel module name becomes btf_vmlinux_extra
 * The sysfs file suffix becomes .extra
 * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA

In addition to these global renames, adjust local variable names and
comments to refer to "extra" BTF rather than "inline" where appropriate.
There are no intended changes to the BTF itself. This is just a rename.

Note that the config name is changed without a transitional step to
migrate old configurations. Users who built a config on the old
BTF_INLINE name will need to update it.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---

Hi Alexei, Andri, Alan,

Although the discussion on the BTF global variable approach [1] is
ongoing, it seems like there is concensus that .BTF.inline should have a
more broad name like ".BTF.extras", and that this should happen soon --
before tools begin consuming it. This patch does that rename.

It is based on Linus's master (applies on bpf tree master as well), as
my understanding is that we'd want the rename to occur before v7.4 is
released. It does unfortunately conflict with commit 6a82d647cfdd9
("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
currently in bpf-next. Thankfully the conflict is minor, just context
lines changing.

I've compile tested y/m/n on Fedora-based configs, booted all of them,
and am working on running BPF selftests now.

[1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.brennan@oracle.com/

Stephen

 .gitignore                                    |   2 +-
 Makefile                                      |   2 +-
 include/asm-generic/vmlinux.lds.h             |  26 +--
 include/linux/btf.h                           |   2 +-
 include/linux/module.h                        |   6 +-
 kernel/bpf/Makefile                           |   2 +-
 kernel/bpf/btf.c                              | 174 +++++++++---------
 kernel/bpf/btf_vmlinux_extra.c                |  29 +++
 kernel/bpf/btf_vmlinux_inline.c               |  29 ---
 kernel/module/main.c                          |  10 +-
 lib/Kconfig.debug                             |  14 +-
 scripts/Makefile.btf                          |  10 +-
 scripts/gen-btf.sh                            |  36 ++--
 scripts/link-vmlinux.sh                       |   4 +-
 scripts/package/kernel.spec                   |   4 +-
 tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
 tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
 tools/bpf/resolve_btfids/main.c               |  38 ++--
 tools/testing/selftests/bpf/config            |   2 +-
 .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
 .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
 21 files changed, 209 insertions(+), 209 deletions(-)
 create mode 100644 kernel/bpf/btf_vmlinux_extra.c
 delete mode 100644 kernel/bpf/btf_vmlinux_inline.c

diff --git a/.gitignore b/.gitignore
index f3efefe2db77a..0f76aae80596e 100644
--- a/.gitignore
+++ b/.gitignore
@@ -73,7 +73,7 @@ modules.order
 /vmlinux.symvers
 /vmlinux.thinlto-index
 /vmlinux.unstripped
-/vmlinux.BTF.inline
+/vmlinux.BTF.extra
 /vmlinux-gdb.py
 /vmlinuz
 /System.map
diff --git a/Makefile b/Makefile
index f60562fdd64b3..50653a3655bd9 100644
--- a/Makefile
+++ b/Makefile
@@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
 CLEAN_FILES += vmlinux.symvers modules-only.symvers \
 	       modules.builtin modules.builtin.modinfo modules.nsdeps \
 	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
-	       vmlinux.BTF.inline \
+	       vmlinux.BTF.extra \
 	       vmlinux.thinlto-index builtin.order \
 	       compile_commands.json rust/test \
 	       rust-project.json .vmlinux.objs .vmlinux.export.c \
diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d699..926c55395be9a 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -675,33 +675,33 @@
 /*
  * .BTF
  */
-#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
-#define BTF_INLINE							\
+#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA
+#define BTF_EXTRA							\
 	. = ALIGN(PAGE_SIZE);						\
-	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
+	.BTF.extra : AT(ADDR(.BTF.extra) - LOAD_OFFSET) {		\
+		BOUNDED_SECTION_BY(.BTF.extra, _BTF_extra)		\
 	}
 #else
-#define BTF_INLINE
+#define BTF_EXTRA
 #endif
 
-#ifdef CONFIG_DEBUG_INFO_BTF_INLINE_MODULE
+#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA_MODULE
 /* __MODULE_NAME_LEN + SHA-256 digest + u32 BTF size */
 #ifdef CONFIG_64BIT
 #define BTF_LINK_SIZE	(64 - 8 + 32 + 4)
 #else
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
-#define BTF_INLINE_LINK						\
+#define BTF_EXTRA_LINK						\
 	. = ALIGN(PAGE_SIZE);					\
-	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
-		__start_BTF_inline_link = .;				\
+	.BTF.extra.link : AT(ADDR(.BTF.extra.link) - LOAD_OFFSET) { \
+		__start_BTF_extra_link = .;				\
 		BYTE(0)						\
 		. += BTF_LINK_SIZE - 1;					\
-		__stop_BTF_inline_link = .;				\
+		__stop_BTF_extra_link = .;				\
 	}
 #else
-#define BTF_INLINE_LINK
+#define BTF_EXTRA_LINK
 #endif
 
 #ifdef CONFIG_DEBUG_INFO_BTF
@@ -710,8 +710,8 @@
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
 		BOUNDED_SECTION_BY(.BTF, _BTF)				\
 	}								\
-	BTF_INLINE							\
-	BTF_INLINE_LINK						\
+	BTF_EXTRA							\
+	BTF_EXTRA_LINK							\
 	. = ALIGN(PAGE_SIZE);						\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
diff --git a/include/linux/btf.h b/include/linux/btf.h
index 7bb3cc973c1f2..eb34dea2465ee 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -123,7 +123,7 @@ struct bpf_prog;
 #define BTF_LINK_SHA256_LEN	32
 
 /*
- * A .BTF.link or .BTF.inline.link section identifies the module which
+ * A .BTF.link or .BTF.extra.link section identifies the module which
  * carries a vmlinux BTF section.  The module name is NUL terminated and the
  * field is padded to __MODULE_NAME_LEN.
  */
diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f35964773..ee0c7446970f9 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -503,9 +503,9 @@ struct module {
 	void *btf_data;
 	void *btf_base_data;
 #endif
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-	unsigned int btf_inline_data_size;
-	void *btf_inline_data;
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	unsigned int btf_extra_data_size;
+	void *btf_extra_data;
 #endif
 #ifdef CONFIG_JUMP_LABEL
 	struct jump_entry *jump_entries;
diff --git a/kernel/bpf/Makefile b/kernel/bpf/Makefile
index 269810b128c46..a403b4f7353e5 100644
--- a/kernel/bpf/Makefile
+++ b/kernel/bpf/Makefile
@@ -42,7 +42,7 @@ obj-$(CONFIG_BPF_SYSCALL) += reuseport_array.o
 endif
 ifeq ($(CONFIG_SYSFS),y)
 obj-$(CONFIG_DEBUG_INFO_BTF) += sysfs_btf.o
-obj-$(CONFIG_DEBUG_INFO_BTF_INLINE) += btf_vmlinux_inline.o
+obj-$(CONFIG_DEBUG_INFO_BTF_EXTRA) += btf_vmlinux_extra.o
 endif
 ifeq ($(CONFIG_BPF_JIT),y)
 obj-$(CONFIG_BPF_SYSCALL) += bpf_struct_ops.o
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 23e8977164e79..d057a20e16a71 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7024,14 +7024,14 @@ static struct btf *btf_parse_split(struct btf_verifier_env *env,
 	return ERR_PTR(err);
 }
 
-static int btf_rebase_inline(struct btf *inline_btf,
+static int btf_rebase_extra(struct btf *extra_btf,
 			     const struct btf *module_btf,
 			     const u32 *module_id_map,
 			     const u32 *module_str_map,
 			     u32 old_module_type_cnt)
 {
-	u32 old_start_id = inline_btf->start_id;
-	u32 old_start_str_off = inline_btf->start_str_off;
+	u32 old_start_id = extra_btf->start_id;
+	u32 old_start_str_off = extra_btf->start_str_off;
 	u32 old_module_start_str_off = old_start_str_off - module_btf->hdr.str_len;
 	u32 new_start_id = btf_nr_types(module_btf);
 	u32 new_start_str_off = module_btf->start_str_off + module_btf->hdr.str_len;
@@ -7040,14 +7040,14 @@ static int btf_rebase_inline(struct btf *inline_btf,
 	u32 i;
 
 	/*
-	 * The inline BTF was parsed relative to the original module BTF. Its
+	 * The extra BTF was parsed relative to the original module BTF. Its
 	 * base IDs must therefore use the map generated when that BTF was
-	 * relocated, while IDs for inline-local types only move by the change
+	 * relocated, while IDs for extra-local types only move by the change
 	 * in the module BTF's starting ID.
 	 */
-	for (i = 0; i < inline_btf->nr_types; i++) {
+	for (i = 0; i < extra_btf->nr_types; i++) {
 		struct btf_field_iter it;
-		struct btf_type *t = inline_btf->types[i];
+		struct btf_type *t = extra_btf->types[i];
 		u32 *id, *str_off;
 		int err;
 
@@ -7086,26 +7086,26 @@ static int btf_rebase_inline(struct btf *inline_btf,
 		}
 	}
 
-	btf_set_base_btf(inline_btf, module_btf);
-	btf_check_sorted(inline_btf);
+	btf_set_base_btf(extra_btf, module_btf);
+	btf_check_sorted(extra_btf);
 	return 0;
 }
 
 static struct btf *btf_parse_module(const char *module_name, const void *data,
 				    unsigned int data_size, void *base_data,
 				    unsigned int base_data_size,
-				    const void *inline_data,
-				    unsigned int inline_data_size,
-				    void **relocated_inline_data)
+				    const void *extra_data,
+				    unsigned int extra_data_size,
+				    void **relocated_extra_data)
 {
-	struct btf *btf = NULL, *inline_btf = NULL, *vmlinux_btf, *base_btf = NULL;
+	struct btf *btf = NULL, *extra_btf = NULL, *vmlinux_btf, *base_btf = NULL;
 	struct btf_verifier_env *env = NULL;
 	struct bpf_verifier_log *log;
 	u32 *module_str_map = NULL;
 	u32 old_module_type_cnt;
 	int err = 0;
 
-	*relocated_inline_data = NULL;
+	*relocated_extra_data = NULL;
 	vmlinux_btf = bpf_get_btf_vmlinux();
 	if (IS_ERR(vmlinux_btf))
 		return vmlinux_btf;
@@ -7137,13 +7137,13 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 	}
 	old_module_type_cnt = btf_nr_types(btf);
 
-	if (inline_data_size) {
-		inline_btf = btf_parse_split(env, module_name, inline_data,
-					     inline_data_size, btf);
-		if (IS_ERR(inline_btf)) {
-			pr_warn("failed to validate module [%s] inline BTF: %ld\n",
-				module_name, PTR_ERR(inline_btf));
-			inline_btf = NULL;
+	if (extra_data_size) {
+		extra_btf = btf_parse_split(env, module_name, extra_data,
+					     extra_data_size, btf);
+		if (IS_ERR(extra_btf)) {
+			pr_warn("failed to validate module [%s] extra BTF: %ld\n",
+				module_name, PTR_ERR(extra_btf));
+			extra_btf = NULL;
 		}
 	}
 
@@ -7156,17 +7156,17 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 		base_btf = vmlinux_btf;
 	}
 
-	if (inline_btf) {
-		err = btf_rebase_inline(inline_btf, btf, btf->base_id_map,
+	if (extra_btf) {
+		err = btf_rebase_extra(extra_btf, btf, btf->base_id_map,
 					module_str_map, old_module_type_cnt);
 		if (err) {
-			pr_warn("failed to relocate module [%s] inline BTF: %d\n",
+			pr_warn("failed to relocate module [%s] extra BTF: %d\n",
 				module_name, err);
-			btf_free(inline_btf);
+			btf_free(extra_btf);
 		} else {
-			*relocated_inline_data = inline_btf->data;
-			inline_btf->data = NULL;
-			btf_free(inline_btf);
+			*relocated_extra_data = extra_btf->data;
+			extra_btf->data = NULL;
+			btf_free(extra_btf);
 		}
 	}
 
@@ -7185,8 +7185,8 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 errout:
 	kvfree(module_str_map);
 	btf_verifier_env_free(env);
-	if (inline_btf)
-		btf_free(inline_btf);
+	if (extra_btf)
+		btf_free(extra_btf);
 	if (!IS_ERR(base_btf) && base_btf != vmlinux_btf)
 		btf_free(base_btf);
 	if (btf)
@@ -9358,8 +9358,8 @@ struct btf_module {
 	struct module *module;
 	struct btf *btf;
 	struct bin_attribute *sysfs_attr;
-	struct bin_attribute *sysfs_inline_attr;
-	void *btf_inline_data;
+	struct bin_attribute *sysfs_extra_attr;
+	void *btf_extra_data;
 	int flags;
 };
 
@@ -9368,12 +9368,12 @@ static DEFINE_MUTEX(btf_module_mutex);
 
 static void purge_cand_cache(struct btf *btf);
 
-#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
-extern char __start_BTF_inline_link[];
-extern char __stop_BTF_inline_link[];
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_EXTRA)
+extern char __start_BTF_extra_link[];
+extern char __stop_BTF_extra_link[];
 
-static struct bin_attribute *vmlinux_inline_attr;
-static const struct btf_link *vmlinux_inline_link;
+static struct bin_attribute *vmlinux_extra_attr;
+static const struct btf_link *vmlinux_extra_link;
 
 static const struct btf_link *btf_parse_link(void *start, unsigned int size)
 {
@@ -9409,45 +9409,45 @@ static bool btf_verify_link(const struct btf_link *link, const struct module *mo
 	return true;
 }
 
-static void btf_vmlinux_inline_lazy_init(void)
+static void btf_vmlinux_extra_lazy_init(void)
 {
-	vmlinux_inline_link = btf_parse_link(__start_BTF_inline_link,
-					     __stop_BTF_inline_link -
-					     __start_BTF_inline_link);
-	if (!vmlinux_inline_link) {
-		pr_warn("invalid vmlinux inline BTF link\n");
+	vmlinux_extra_link = btf_parse_link(__start_BTF_extra_link,
+					    __stop_BTF_extra_link -
+					    __start_BTF_extra_link);
+	if (!vmlinux_extra_link) {
+		pr_warn("invalid vmlinux extra BTF link\n");
 		return;
 	}
-	vmlinux_inline_attr = sysfs_btf_add("vmlinux.inline", NULL,
-					    vmlinux_inline_link->btf_size, true,
-					    vmlinux_inline_link->module_name);
-	if (IS_ERR(vmlinux_inline_attr)) {
-		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
-			PTR_ERR(vmlinux_inline_attr));
-		vmlinux_inline_attr = NULL;
+	vmlinux_extra_attr = sysfs_btf_add("vmlinux.extra", NULL,
+					   vmlinux_extra_link->btf_size, true,
+					   vmlinux_extra_link->module_name);
+	if (IS_ERR(vmlinux_extra_attr)) {
+		pr_warn("failed to register vmlinux extra BTF in sysfs: %ld\n",
+			PTR_ERR(vmlinux_extra_attr));
+		vmlinux_extra_attr = NULL;
 	}
 }
 
-static bool btf_module_is_vmlinux_inline(const struct module *mod)
+static bool btf_module_is_vmlinux_extra(const struct module *mod)
 {
-	return vmlinux_inline_link && !strcmp(mod->name, vmlinux_inline_link->module_name);
+	return vmlinux_extra_link && !strcmp(mod->name, vmlinux_extra_link->module_name);
 }
 
-static int btf_module_handle_vmlinux_inline(const struct module *mod)
+static int btf_module_handle_vmlinux_extra(const struct module *mod)
 {
 	void *data;
 
-	if (!mod->btf_inline_data ||
-	    mod->btf_inline_data_size != vmlinux_inline_link->btf_size)
+	if (!mod->btf_extra_data ||
+	    mod->btf_extra_data_size != vmlinux_extra_link->btf_size)
 		return -EINVAL;
 
-	data = vmalloc_user(mod->btf_inline_data_size);
+	data = vmalloc_user(mod->btf_extra_data_size);
 	if (!data)
 		return -ENOMEM;
-	memcpy(data, mod->btf_inline_data, mod->btf_inline_data_size);
+	memcpy(data, mod->btf_extra_data, mod->btf_extra_data_size);
 
-	if (!btf_verify_link(vmlinux_inline_link, mod, data, mod->btf_inline_data_size) ||
-	    !sysfs_btf_update(vmlinux_inline_attr, data)) {
+	if (!btf_verify_link(vmlinux_extra_link, mod, data, mod->btf_extra_data_size) ||
+	    !sysfs_btf_update(vmlinux_extra_attr, data)) {
 		kvfree(data);
 		return -EINVAL;
 	}
@@ -9456,21 +9456,21 @@ static int btf_module_handle_vmlinux_inline(const struct module *mod)
 
 #else
 
-static bool btf_module_is_vmlinux_inline(const struct module *mod)
+static bool btf_module_is_vmlinux_extra(const struct module *mod)
 {
 	return false;
 }
 
-static int btf_module_handle_vmlinux_inline(const struct module *mod)
+static int btf_module_handle_vmlinux_extra(const struct module *mod)
 {
 	return 0;
 }
 
-static void btf_vmlinux_inline_lazy_init(void)
+static void btf_vmlinux_extra_lazy_init(void)
 {
 }
 
-#endif /* IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE) */
+#endif /* IS_MODULE(CONFIG_DEBUG_INFO_BTF_EXTRA) */
 
 static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			     void *module)
@@ -9479,8 +9479,8 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 	struct module *mod = module;
 	struct bin_attribute *attr;
 	struct btf *btf;
-	void *inline_data = NULL, *relocated_inline_data = NULL;
-	unsigned int inline_data_size = 0;
+	void *extra_data = NULL, *relocated_extra_data = NULL;
+	unsigned int extra_data_size = 0;
 	int err = 0;
 
 	if (op != MODULE_STATE_COMING && op != MODULE_STATE_LIVE &&
@@ -9489,15 +9489,15 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 
 	switch (op) {
 	case MODULE_STATE_COMING:
-		if (btf_module_is_vmlinux_inline(mod)) {
-			err = btf_module_handle_vmlinux_inline(mod);
+		if (btf_module_is_vmlinux_extra(mod)) {
+			err = btf_module_handle_vmlinux_extra(mod);
 			break;
 		}
 
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-		if (mod->btf_inline_data_size) {
-			inline_data = mod->btf_inline_data;
-			inline_data_size = mod->btf_inline_data_size;
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+		if (mod->btf_extra_data_size) {
+			extra_data = mod->btf_extra_data;
+			extra_data_size = mod->btf_extra_data_size;
 		}
 #endif
 		if (!mod->btf_data_size)
@@ -9509,8 +9509,8 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		}
 		btf = btf_parse_module(mod->name, mod->btf_data, mod->btf_data_size,
 				       mod->btf_base_data, mod->btf_base_data_size,
-				       inline_data, inline_data_size,
-				       &relocated_inline_data);
+				       extra_data, extra_data_size,
+				       &relocated_extra_data);
 		if (IS_ERR(btf)) {
 			kfree(btf_mod);
 			if (!IS_ENABLED(CONFIG_MODULE_ALLOW_BTF_MISMATCH)) {
@@ -9525,7 +9525,7 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		err = btf_alloc_id(btf);
 		if (err) {
 			btf_free(btf);
-			kvfree(relocated_inline_data);
+			kvfree(relocated_extra_data);
 			kfree(btf_mod);
 			goto out;
 		}
@@ -9534,7 +9534,7 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		mutex_lock(&btf_module_mutex);
 		btf_mod->module = module;
 		btf_mod->btf = btf;
-		btf_mod->btf_inline_data = relocated_inline_data;
+		btf_mod->btf_extra_data = relocated_extra_data;
 		list_add(&btf_mod->list, &btf_modules);
 		mutex_unlock(&btf_module_mutex);
 
@@ -9545,19 +9545,19 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		}
 		btf_mod->sysfs_attr = attr;
 
-		if (relocated_inline_data) {
-			char name[MODULE_NAME_LEN + sizeof(".inline")];
+		if (relocated_extra_data) {
+			char name[MODULE_NAME_LEN + sizeof(".extra")];
 
-			snprintf(name, sizeof(name), "%s.inline", mod->name);
-			attr = sysfs_btf_add(name, relocated_inline_data,
-					     inline_data_size, false, NULL);
+			snprintf(name, sizeof(name), "%s.extra", mod->name);
+			attr = sysfs_btf_add(name, relocated_extra_data,
+					     extra_data_size, false, NULL);
 			if (IS_ERR(attr)) {
-				kvfree(relocated_inline_data);
-				btf_mod->btf_inline_data = NULL;
+				kvfree(relocated_extra_data);
+				btf_mod->btf_extra_data = NULL;
 				err = 0;
 				break;
 			}
-			btf_mod->sysfs_inline_attr = attr;
+			btf_mod->sysfs_extra_attr = attr;
 		}
 		break;
 	case MODULE_STATE_LIVE:
@@ -9591,9 +9591,9 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			list_del(&btf_mod->list);
 			if (btf_mod->sysfs_attr)
 				sysfs_btf_remove(btf_mod->sysfs_attr);
-			if (btf_mod->sysfs_inline_attr)
-				sysfs_btf_remove(btf_mod->sysfs_inline_attr);
-			kvfree(btf_mod->btf_inline_data);
+			if (btf_mod->sysfs_extra_attr)
+				sysfs_btf_remove(btf_mod->sysfs_extra_attr);
+			kvfree(btf_mod->btf_extra_data);
 			purge_cand_cache(btf_mod->btf);
 			btf_put(btf_mod->btf);
 			kfree(btf_mod);
@@ -9612,7 +9612,7 @@ static struct notifier_block btf_module_nb = {
 
 static int __init btf_module_init(void)
 {
-	btf_vmlinux_inline_lazy_init();
+	btf_vmlinux_extra_lazy_init();
 	register_module_notifier(&btf_module_nb);
 	return 0;
 }
diff --git a/kernel/bpf/btf_vmlinux_extra.c b/kernel/bpf/btf_vmlinux_extra.c
new file mode 100644
index 0000000000000..06c39078d1db6
--- /dev/null
+++ b/kernel/bpf/btf_vmlinux_extra.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026, Oracle and/or its affiliates. */
+/*
+ * Provide extra kernel BTF information for use by BPF tools.
+ */
+#include <linux/btf.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+
+#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_EXTRA)
+extern char __start_BTF_extra[];
+extern char __stop_BTF_extra[];
+#endif
+
+static int __init btf_vmlinux_extra_init(void)
+{
+#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	size_t data_size = __stop_BTF_extra - __start_BTF_extra;
+
+	if (data_size)
+		sysfs_btf_add("vmlinux.extra", __start_BTF_extra, data_size, true, NULL);
+#endif
+	return 0;
+}
+subsys_initcall(btf_vmlinux_extra_init);
+
+MODULE_DESCRIPTION("BTF extra information for vmlinux");
+MODULE_LICENSE("GPL");
diff --git a/kernel/bpf/btf_vmlinux_inline.c b/kernel/bpf/btf_vmlinux_inline.c
deleted file mode 100644
index d5c599d9f7295..0000000000000
--- a/kernel/bpf/btf_vmlinux_inline.c
+++ /dev/null
@@ -1,29 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* Copyright (c) 2026, Oracle and/or its affiliates. */
-/*
- * Provide kernel BTF inline function information for use by BPF tools.
- */
-#include <linux/btf.h>
-#include <linux/init.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-
-#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_INLINE)
-extern char __start_BTF_inline[];
-extern char __stop_BTF_inline[];
-#endif
-
-static int __init btf_vmlinux_inline_init(void)
-{
-#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_INLINE)
-	size_t data_size = __stop_BTF_inline - __start_BTF_inline;
-
-	if (data_size)
-		sysfs_btf_add("vmlinux.inline", __start_BTF_inline, data_size, true, NULL);
-#endif
-	return 0;
-}
-subsys_initcall(btf_vmlinux_inline_init);
-
-MODULE_DESCRIPTION("BTF inline information for vmlinux");
-MODULE_LICENSE("GPL");
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c1..4193d66bee5a7 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -2735,9 +2735,9 @@ static int find_module_sections(struct module *mod, struct load_info *info)
 	mod->btf_base_data = any_section_objs(info, ".BTF.base", 1,
 					      &mod->btf_base_data_size);
 #endif
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-	mod->btf_inline_data = any_section_objs(info, ".BTF.inline", 1,
-						&mod->btf_inline_data_size);
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	mod->btf_extra_data = any_section_objs(info, ".BTF.extra", 1,
+						&mod->btf_extra_data_size);
 #endif
 #ifdef CONFIG_JUMP_LABEL
 	mod->jump_entries = section_objs(info, "__jump_table",
@@ -3193,8 +3193,8 @@ static noinline int do_init_module(struct module *mod)
 	mod->btf_data = NULL;
 	mod->btf_base_data = NULL;
 #endif
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-	mod->btf_inline_data = NULL;
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	mod->btf_extra_data = NULL;
 #endif
 	/*
 	 * We want to free module_init, but be aware that kallsyms may be
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a6..2baf48c4137da 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -438,17 +438,17 @@ config DEBUG_INFO_BTF_MODULES
 	help
 	  Generate compact split BTF type information for kernel modules.
 
-config DEBUG_INFO_BTF_INLINE
-	tristate "Provide information about inline sites in BTF"
+config DEBUG_INFO_BTF_EXTRA
+	tristate "Provide additional BTF data in .BTF.extra sections"
 	default n
 	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
 	select DEBUG_INFO_BTF_MODULES if MODULES
 	help
-	  Generate information about inline sites in .BTF.inline sections.
-	  These sections contain split BTF relative to the kernel or module BTF
-	  and are made available in /sys/kernel/btf with a ".inline" suffix.
-	  The information describes inline locations and how to retrieve their
-	  associated parameters.
+	  Generate additional BTF data in .BTF.extra sections.  These sections
+	  contain split BTF relative to the kernel or module BTF and are made
+	  available in /sys/kernel/btf with a ".extra" suffix.  The information
+	  describes inline locations and how to retrieve their associated
+	  parameters.
 
 config MODULE_ALLOW_BTF_MISMATCH
 	bool "Allow loading modules with non-matching BTF type info"
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 98012344a81ec..7182dbac570f8 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -22,14 +22,14 @@ endif
 
 pahole-flags-$(CONFIG_PAHOLE_HAS_LANG_EXCLUDE)		+= --lang_exclude=rust
 
-btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
-ifneq ($(btf-inline),)
-btf-inline-feat := inline
-pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
+btf-extra := $(CONFIG_DEBUG_INFO_BTF_EXTRA)
+ifneq ($(btf-extra),)
+btf-extra-feat := inline
+pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-extra-feat)
 endif
 
 export PAHOLE_FLAGS := $(pahole-flags-y)
-export BTF_INLINE := $(btf-inline)
+export BTF_EXTRA := $(btf-extra)
 
 resolve-btfids-flags-y :=
 resolve-btfids-flags-$(CONFIG_WERROR) += --fatal_warnings
diff --git a/scripts/gen-btf.sh b/scripts/gen-btf.sh
index b17f1189298a5..913e3fe1e02dc 100755
--- a/scripts/gen-btf.sh
+++ b/scripts/gen-btf.sh
@@ -68,7 +68,7 @@ esac
 
 gen_btf_data()
 {
-	inline=${BTF_INLINE:+--inline}
+	extra=${BTF_EXTRA:+--extra}
 	btf1="${ELF_FILE}.BTF.1"
 	${PAHOLE} -J ${PAHOLE_FLAGS}			\
 		${BTF_BASE:+--btf_base ${BTF_BASE}}	\
@@ -77,7 +77,7 @@ gen_btf_data()
 
 	${RESOLVE_BTFIDS} ${RESOLVE_BTFIDS_FLAGS}	\
 		${BTF_BASE:+--btf_base ${BTF_BASE}}	\
-		${inline}				\
+		${extra}				\
 		--btf ${btf1} "${ELF_FILE}"
 }
 
@@ -93,18 +93,18 @@ gen_btf_o()
 	${OBJCOPY} --add-section .BTF=${ELF_FILE}.BTF \
 		--set-section-flags .BTF=alloc,readonly ${btf_data}
 	ONLY_SEC="--only-section=.BTF"
-	btf_inline=${ELF_FILE}.BTF.inline
-	if [ "${BTF_INLINE}" = "m" ]; then
-		if [ -f "${btf_inline}" ]; then
-			cp "${btf_inline}" "${objtree}/vmlinux.BTF.inline"
+	btf_extra=${ELF_FILE}.BTF.extra
+	if [ "${BTF_EXTRA}" = "m" ]; then
+		if [ -f "${btf_extra}" ]; then
+			cp "${btf_extra}" "${objtree}/vmlinux.BTF.extra"
 		else
-			rm -f "${objtree}/vmlinux.BTF.inline"
+			rm -f "${objtree}/vmlinux.BTF.extra"
 		fi
 	fi
-	if [ "${BTF_INLINE}" = "y" ] && [ -f "${btf_inline}" ]; then
-		${OBJCOPY} --add-section .BTF.inline=${btf_inline} \
-			--set-section-flags .BTF.inline=alloc,readonly ${btf_data}
-		ONLY_SEC="${ONLY_SEC} --only-section=.BTF.inline"
+	if [ "${BTF_EXTRA}" = "y" ] && [ -f "${btf_extra}" ]; then
+		${OBJCOPY} --add-section .BTF.extra=${btf_extra} \
+			--set-section-flags .BTF.extra=alloc,readonly ${btf_data}
+		ONLY_SEC="${ONLY_SEC} --only-section=.BTF.extra"
 	fi
 	${OBJCOPY} ${ONLY_SEC} --strip-all ${btf_data}
 
@@ -127,14 +127,14 @@ embed_btf_data()
 	if [ -f "${btf_base}" ]; then
 		${OBJCOPY} --add-section .BTF.base=${btf_base} ${ELF_FILE}
 	fi
-	btf_inline=${ELF_FILE}.BTF.inline
+	btf_extra=${ELF_FILE}.BTF.extra
 	case "${ELF_FILE}" in
-	*/btf_vmlinux_inline.ko)
-		btf_inline=${BTF_BASE}.BTF.inline
+	*/btf_vmlinux_extra.ko)
+		btf_extra=${BTF_BASE}.BTF.extra
 		;;
 	esac
-	if [ -n "${BTF_INLINE}" ] && [ -f "${btf_inline}" ]; then
-		${OBJCOPY} --add-section .BTF.inline=${btf_inline} ${ELF_FILE}
+	if [ -n "${BTF_EXTRA}" ] && [ -f "${btf_extra}" ]; then
+		${OBJCOPY} --add-section .BTF.extra=${btf_extra} ${ELF_FILE}
 	fi
 	btf_ids="${ELF_FILE}.BTF_ids"
 	if [ -f "${btf_ids}" ]; then
@@ -146,8 +146,8 @@ cleanup()
 {
 	rm -f "${ELF_FILE}.BTF.1"
 	rm -f "${ELF_FILE}.BTF"
-	rm -f "${ELF_FILE}.BTF.inline"
-	rm -f "${ELF_FILE}.BTF.inline.link"
+	rm -f "${ELF_FILE}.BTF.extra"
+	rm -f "${ELF_FILE}.BTF.extra.link"
 	if [ "${BTFGEN_MODE}" = "module" ]; then
 		rm -f "${ELF_FILE}.BTF.base"
 		rm -f "${ELF_FILE}.BTF_ids"
diff --git a/scripts/link-vmlinux.sh b/scripts/link-vmlinux.sh
index d5710e900bd40..63823f9cd73d6 100755
--- a/scripts/link-vmlinux.sh
+++ b/scripts/link-vmlinux.sh
@@ -295,9 +295,9 @@ vmlinux_link "${VMLINUX}"
 
 if is_enabled CONFIG_DEBUG_INFO_BTF; then
 	info BTFIDS ${VMLINUX}
-	if [ "${BTF_INLINE}" = "m" ]; then
+	if [ "${BTF_EXTRA}" = "m" ]; then
 		${RESOLVE_BTFIDS} --patch_btfids ${btfids_vmlinux} \
-			--btf_link .BTF.inline:btf_vmlinux_inline:vmlinux.BTF.inline \
+			--btf_link .BTF.extra:btf_vmlinux_extra:vmlinux.BTF.extra \
 			${VMLINUX}
 	else
 		${RESOLVE_BTFIDS} --patch_btfids ${btfids_vmlinux} ${VMLINUX}
diff --git a/scripts/package/kernel.spec b/scripts/package/kernel.spec
index 8f0933cbbe452..479d9b1276ea8 100644
--- a/scripts/package/kernel.spec
+++ b/scripts/package/kernel.spec
@@ -68,13 +68,13 @@ This package provides debug information for the kernel image and modules from th
 %undefine _debugsource_packages
 %undefine _debuginfo_subpackages
 
-# Preserve .BTF,  .BTF.base and .BTF.inline sections in kernel modules during
+# Preserve .BTF,  .BTF.base and .BTF.extra sections in kernel modules during
 # debuginfo stripping. find-debuginfo.sh uses eu-strip which removes
 # non-allocated ELF sections like .BTF by default. .BTF.base is required for
 # BTF distillation support; without it, module BTF validation fails.
 %global with_keep_section %(%{__find_debuginfo} --help 2>&1 | grep -c keep-section)
 %if %{with_keep_section}
-%global _find_debuginfo_opts -r --keep-section .BTF --keep-section .BTF.base --keep-section .BTF.inline
+%global _find_debuginfo_opts -r --keep-section .BTF --keep-section .BTF.base --keep-section .BTF.extra
 %else
 %global _find_debuginfo_opts -r
 %endif
diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d70e7f22..92d23dc3f8db0 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -79,25 +79,25 @@ static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
 }
 
 /*
- * Split the `src` into `main_out` base and `inline_out`,
+ * Split the `src` into `main_out` base and `extra_out`,
  * according to `colors` array. Relative ordering remains
  * the same as in `src`.
  */
 int btf_split_by_color(struct btf *src, const __u8 *colors,
-		       struct btf **main_out, struct btf **inline_out)
+		       struct btf **main_out, struct btf **extra_out)
 {
 	LIBBPF_OPTS(btf_new_opts, opts,
 		    .base_btf = (struct btf *)btf__base_btf(src),
 		    .add_layout = btf_header(src)->layout_len != 0,
 	);
-	struct btf *main_btf, *inline_btf = NULL;
+	struct btf *main_btf, *extra_btf = NULL;
 	__u32 start_id = opts.base_btf ? btf__type_cnt(opts.base_btf) : 1;
 	__u32 type_cnt = btf__type_cnt(src);
 	__u32 *id_map, i;
 	int err = -ENOMEM;
 
 	*main_out = NULL;
-	*inline_out = NULL;
+	*extra_out = NULL;
 	id_map = malloc((type_cnt - start_id ?: 1) * sizeof(*id_map));
 	if (!id_map)
 		return -ENOMEM;
@@ -115,30 +115,30 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 		id_map[i - start_id] = err;
 	}
 	/*
-	 * Copy LOC marked types to `inline_out`.
+	 * Copy LOC marked types to `extra_out`.
 	 * `main_btf` types count is stable at this point.
 	 */
-	inline_btf = btf__new_empty_split(main_btf);
-	if (!inline_btf) {
+	extra_btf = btf__new_empty_split(main_btf);
+	if (!extra_btf) {
 		err = -ENOMEM;
 		goto out;
 	}
 	for (i = start_id; i < type_cnt; i++) {
 		if (colors[i] != BTF_COLOR_LOC)
 			continue;
-		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
+		err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
 			goto out;
 		id_map[i - start_id] = err;
 	}
 	remap(main_btf, id_map, start_id);
-	remap(inline_btf, id_map, start_id);
+	remap(extra_btf, id_map, start_id);
 	*main_out = main_btf;
-	*inline_out = inline_btf;
+	*extra_out = extra_btf;
 	free(id_map);
 	return 0;
 out:
-	btf__free(inline_btf);
+	btf__free(extra_btf);
 	btf__free(main_btf);
 	free(id_map);
 	return err;
diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
index 56a85a242d6bd..311795492429a 100644
--- a/tools/bpf/resolve_btfids/btf_colors.h
+++ b/tools/bpf/resolve_btfids/btf_colors.h
@@ -19,6 +19,6 @@ void btf_mark_reachable(struct btf *btf, __u32 root, enum btf_color color,
 			__u8 *colors, __u32 *worklist);
 
 int btf_split_by_color(struct btf *src, const __u8 *colors,
-		       struct btf **main_out, struct btf **inline_out);
+		       struct btf **main_out, struct btf **extra_out);
 
 #endif
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 5ad5473563034..62b81431a75e9 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -144,10 +144,10 @@ struct object {
 
 	struct btf *btf;
 	struct btf *base_btf;
-	struct btf *inline_btf;
+	struct btf *extra_btf;
 	struct btf *orig_btf;
 	bool distill_base;
-	bool extract_inline;
+	bool extract_extra;
 
 	struct {
 		int		 fd;
@@ -1785,14 +1785,14 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
 		return false;
 	default:
 		/*
-		 * Ordinary types stay in base btf even if only inline records use them.
+		 * Ordinary types stay in base btf even if only extra records use them.
 		 * Should we relax this?
 		 */
 		return true;
 	}
 }
 
-/* Mark which types should go to .BTF.inline */
+/* Mark which types should go to .BTF.extra */
 static int color_btf(struct object *obj, __u8 *colors)
 {
 	struct btf *btf = obj->btf;
@@ -1824,9 +1824,9 @@ static int color_btf(struct object *obj, __u8 *colors)
 	return 0;
 }
 
-static int extract_inline_btf(struct object *obj)
+static int extract_extra_btf(struct object *obj)
 {
-	struct btf *btf = obj->btf, *main_btf, *inline_btf;
+	struct btf *btf = obj->btf, *main_btf, *extra_btf;
 	__u8 *colors;
 	int err;
 
@@ -1836,11 +1836,11 @@ static int extract_inline_btf(struct object *obj)
 	err = color_btf(obj, colors);
 	if (err)
 		goto out;
-	err = btf_split_by_color(btf, colors, &main_btf, &inline_btf);
+	err = btf_split_by_color(btf, colors, &main_btf, &extra_btf);
 	if (!err) {
 		obj->orig_btf = btf;
 		obj->btf = main_btf;
-		obj->inline_btf = inline_btf;
+		obj->extra_btf = extra_btf;
 	}
 out:
 	free(colors);
@@ -1942,10 +1942,10 @@ static int finalize_btf(struct object *obj)
 		return err;
 	}
 
-	if (obj->extract_inline) {
-		err = extract_inline_btf(obj);
+	if (obj->extract_extra) {
+		err = extract_extra_btf(obj);
 		if (err) {
-			pr_err("FAILED to extract inline BTF: %s\n", strerror(-err));
+			pr_err("FAILED to extract extra BTF: %s\n", strerror(-err));
 			return err;
 		}
 	}
@@ -2111,8 +2111,8 @@ int main(int argc, const char **argv)
 			    "turn warnings into errors"),
 		OPT_BOOLEAN(0, "distill_base", &obj.distill_base,
 			    "distill --btf_base and emit .BTF.base section data"),
-		OPT_BOOLEAN(0, "inline", &obj.extract_inline,
-			    "extract location BTF into a .BTF.inline file"),
+		OPT_BOOLEAN(0, "extra", &obj.extract_extra,
+			    "extract location BTF into a .BTF.extra file"),
 		OPT_CALLBACK(0, "btf_link", &btf_links, "section:module:btf-file",
 			     "patch a BTF link with --patch_btfids", parse_btf_link),
 		OPT_STRING(0, "patch_btfids", &btfids_path, "file",
@@ -2151,7 +2151,7 @@ int main(int argc, const char **argv)
 	}
 	if (elf_collect(&obj))
 		goto out;
-	if (obj.extract_inline && collect_func_symbols(&obj))
+	if (obj.extract_extra && collect_func_symbols(&obj))
 		goto out;
 
 	/*
@@ -2203,9 +2203,9 @@ int main(int argc, const char **argv)
 		if (err)
 			goto out;
 	}
-	if (obj.inline_btf) {
-		err = make_out_path(out_path, sizeof(out_path), obj.path, BTF_ELF_SEC ".inline");
-		err = err ?: dump_raw_btf(obj.inline_btf, out_path);
+	if (obj.extra_btf) {
+		err = make_out_path(out_path, sizeof(out_path), obj.path, BTF_ELF_SEC ".extra");
+		err = err ?: dump_raw_btf(obj.extra_btf, out_path);
 		if (err)
 			goto out;
 	}
@@ -2214,11 +2214,11 @@ int main(int argc, const char **argv)
 out:
 	free_btf_links(&btf_links);
 	/*
-	 * Free BTFs in reverse dependency order.  inline_btf borrows obj.btf;
+	 * Free BTFs in reverse dependency order.  extra_btf borrows obj.btf;
 	 * obj.btf can borrow a base owned by orig_btf or obj.base_btf, and
 	 * orig_btf can also borrow obj.base_btf.
 	 */
-	btf__free(obj.inline_btf);
+	btf__free(obj.extra_btf);
 	btf__free(obj.btf);
 	btf__free(obj.orig_btf);
 	btf__free(obj.base_btf);
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 49dfe939467cc..872470acff250 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -23,7 +23,7 @@ CONFIG_CRYPTO_ECB=y
 CONFIG_CRYPTO_AES=y
 CONFIG_DEBUG_INFO=y
 CONFIG_DEBUG_INFO_BTF=y
-CONFIG_DEBUG_INFO_BTF_INLINE=y
+CONFIG_DEBUG_INFO_BTF_EXTRA=y
 CONFIG_DEBUG_INFO_DWARF4=y
 CONFIG_DMABUF_HEAPS=y
 CONFIG_DMABUF_HEAPS_SYSTEM=y
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
index e630e5f0f5fa5..aa274fe3a7dcb 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
@@ -6,7 +6,7 @@
 #include <bpf/libbpf.h>
 
 #define BTF_SYSFS_DIR		"/sys/kernel/btf"
-#define BTF_INLINE_SUFFIX	".inline"
+#define BTF_INLINE_SUFFIX	".extra"
 
 /*
  * For a specific inline site, verify we have the right function,
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
index 3fde8598189f4..76834fa31e188 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
@@ -11,7 +11,7 @@
 #include <unistd.h>
 
 #define BTF_SYSFS_DIR		"/sys/kernel/btf"
-#define BTF_INLINE_SUFFIX	".inline"
+#define BTF_INLINE_SUFFIX	".extra"
 
 static void test_btf_mmap_sysfs(const char *path, struct btf *base)
 {
-- 
2.52.0

